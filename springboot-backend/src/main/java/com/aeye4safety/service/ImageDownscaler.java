package com.aeye4safety.service;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import javax.imageio.IIOImage;
import javax.imageio.ImageIO;
import javax.imageio.ImageWriteParam;
import javax.imageio.ImageWriter;
import javax.imageio.stream.MemoryCacheImageOutputStream;
import java.awt.Graphics2D;
import java.awt.RenderingHints;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.util.Iterator;

final class ImageDownscaler {
    private static final Logger log = LoggerFactory.getLogger(ImageDownscaler.class);

    private static final float[] QUALITIES = {0.85f, 0.7f, 0.55f, 0.4f, 0.3f};
    private static final int[] MAX_EDGES = {1600, 1280, 1024, 800, 640};

    private ImageDownscaler() {}

    static byte[] toJpegUnder(byte[] original, int maxBytes) {
        try {
            BufferedImage source = ImageIO.read(new ByteArrayInputStream(original));
            if (source == null) return null;
            byte[] best = null;
            for (int edge : MAX_EDGES) {
                BufferedImage scaled = resize(source, edge);
                for (float q : QUALITIES) {
                    byte[] jpeg = toJpeg(scaled, q);
                    if (jpeg == null) return null;
                    best = jpeg;
                    if (jpeg.length <= maxBytes) {
                        log.debug("Shrunk image {} -> {} bytes (edge {}, quality {})",
                                original.length, jpeg.length, edge, q);
                        return jpeg;
                    }
                }
            }
            return best != null && best.length <= maxBytes ? best : null;
        } catch (Exception e) {
            log.warn("Could not re-encode the uploaded image: {}", e.getMessage());
            return null;
        }
    }

    private static BufferedImage resize(BufferedImage src, int maxEdge) {
        int w = src.getWidth();
        int h = src.getHeight();
        double factor = Math.min(1.0, (double) maxEdge / Math.max(w, h));
        int nw = Math.max(1, (int) Math.round(w * factor));
        int nh = Math.max(1, (int) Math.round(h * factor));
        BufferedImage out = new BufferedImage(nw, nh, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = out.createGraphics();
        try {
            g.setRenderingHint(RenderingHints.KEY_INTERPOLATION, RenderingHints.VALUE_INTERPOLATION_BILINEAR);
            g.setRenderingHint(RenderingHints.KEY_RENDERING, RenderingHints.VALUE_RENDER_QUALITY);
            g.drawImage(src, 0, 0, nw, nh, null);
        } finally {
            g.dispose();
        }
        return out;
    }

    private static byte[] toJpeg(BufferedImage img, float quality) throws Exception {
        Iterator<ImageWriter> writers = ImageIO.getImageWritersByFormatName("jpeg");
        if (!writers.hasNext()) return null;
        ImageWriter writer = writers.next();
        try (ByteArrayOutputStream out = new ByteArrayOutputStream();
             MemoryCacheImageOutputStream ios = new MemoryCacheImageOutputStream(out)) {
            writer.setOutput(ios);
            ImageWriteParam p = writer.getDefaultWriteParam();
            if (p.canWriteCompressed()) {
                p.setCompressionMode(ImageWriteParam.MODE_EXPLICIT);
                p.setCompressionQuality(quality);
            }
            writer.write(null, new IIOImage(img, null, null), p);
            ios.flush();
            return out.toByteArray();
        } finally {
            writer.dispose();
        }
    }
}

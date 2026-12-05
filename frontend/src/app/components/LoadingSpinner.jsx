"use client"

export default function LoadingSpinner({ message = "Loading" }) {
  return (
    <div className="lbl-board lbl-board--narrow lbl-board--center">
      <p className="lbl-reason" role="status">{message}</p>
    </div>
  )
}

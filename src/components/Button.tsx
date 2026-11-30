type Props = { label: string; isDisabled?: boolean; onClick: () => void };

export function Button({ label, isDisabled = false, onClick }: Props) {
  return (
    <button disabled={isDisabled} onClick={onClick}>
      {label}
    </button>
  );
}

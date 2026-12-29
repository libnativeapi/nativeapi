import { cn } from '@/lib/utils'
import markUrl from '@/assets/nativeapi.svg?inline'

interface BrandLockupProps {
  className?: string
}

export function BrandLockup({ className }: BrandLockupProps) {
  return (
    <svg
      viewBox="0 0 520 128"
      className={cn('text-foreground dark:text-slate-300', className)}
      role="img"
      aria-label="nativeapi"
    >
      <title>nativeapi</title>
      <image href={markUrl} width={128} height={128} />
      <text
        x="140"
        y="96"
        fontFamily="system-ui, -apple-system, sans-serif"
        fontWeight="800"
        fontSize="92"
        letterSpacing="-0.05em"
        fill="currentColor"
      >
        nativeapi
      </text>
    </svg>
  )
}

import markUrl from '@/assets/nativeapi.svg?inline'

export function BrandIcon({ className }: { className?: string }) {
  return <img src={markUrl} alt="" width={128} height={128} className={className} />
}

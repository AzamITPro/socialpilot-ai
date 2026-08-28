/**
 * Utility function for merging Tailwind CSS class names.
 *
 * WHY THIS EXISTS:
 * When building reusable components, you often need to merge CSS classes
 * from props with default classes. Two problems arise:
 * 1. Duplicate classes (e.g., "p-4 p-2") — tailwind-merge resolves this
 *    by keeping only the last one.
 * 2. Conditional classes (e.g., only add "bg-red" if error) — clsx handles
 *    this by accepting objects and arrays.
 *
 * EXAMPLE:
 *   cn("p-4 text-red", isActive && "bg-blue", "p-2")
 *   => "text-red bg-blue p-2"  (p-4 removed because p-2 wins)
 */
import { type ClassValue, clsx } from "clsx";
import { twMerge } from "tailwind-merge";

export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs));
}

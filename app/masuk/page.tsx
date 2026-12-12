import type { Metadata } from "next";
import MasukForm from "./MasukForm";

export const metadata: Metadata = {
  title: "Masuk: Hongo Study SRS",
  description: "Masuk dengan Google atau email untuk menyinkronkan progres Hongo Study SRS lintas perangkat.",
};

export default function MasukPage() {
  return <MasukForm />;
}

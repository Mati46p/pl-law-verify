import PlLaw.Ext

/-! DU/2001/733: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_733
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/84" => .uchylony
  | "DU/1987/165" => .uchylony
  | "DU/1989/108" => .uchylony
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/57" => .uchylony
  | "DU/1990/19" => .uchylony
  | "DU/1990/190" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1991/496" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1119" => .uchylony
  | "DU/1998/414" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/787" => .uchylony
  | "DU/1999/1001" => .obowiazujacy
  | "DU/1999/1281" => .uchylony
  | "DU/1999/170" => .uchylony
  | "DU/1999/885" => .uchylony
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1317" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/238" => .obowiazujacy
  | "DU/2000/46" => .uchylony
  | "DU/2000/67" => .obowiazujacy
  | "DU/2000/946" => .uchylony
  | "DU/2000/988" => .uchylony
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/386" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨103, "DU/1998/668"⟩, ⟨103, "DU/1998/756"⟩, ⟨103, "DU/1998/1118"⟩, ⟨103, "DU/1999/1001"⟩, ⟨103, "DU/2000/136"⟩, ⟨103, "DU/2000/238"⟩, ⟨113, "DU/1964/296"⟩, ⟨114, "DU/1964/296"⟩, ⟨164, "DU/1964/93"⟩, ⟨187, "DU/1989/178"⟩, ⟨187, "DU/1989/192"⟩, ⟨187, "DU/1990/198"⟩, ⟨187, "DU/1991/496"⟩, ⟨187, "DU/1994/388"⟩, ⟨187, "DU/1964/93"⟩, ⟨214, "DU/2000/67"⟩, ⟨214, "DU/2000/1041"⟩, ⟨214, "DU/2001/27"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨103, "DU/1998/414"⟩, ⟨103, "DU/1999/170"⟩, ⟨103, "DU/1999/885"⟩, ⟨103, "DU/1990/506"⟩, ⟨187, "DU/1987/165"⟩, ⟨187, "DU/1989/57"⟩, ⟨187, "DU/1989/108"⟩, ⟨187, "DU/1990/19"⟩, ⟨187, "DU/1990/190"⟩, ⟨187, "DU/1974/84"⟩, ⟨214, "DU/1998/787"⟩, ⟨214, "DU/1998/1119"⟩, ⟨214, "DU/1999/1281"⟩, ⟨214, "DU/2000/46"⟩, ⟨214, "DU/2000/946"⟩, ⟨214, "DU/2000/988"⟩, ⟨214, "DU/2000/1317"⟩, ⟨214, "DU/2001/386"⟩, ⟨214, "DU/1994/509"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_733

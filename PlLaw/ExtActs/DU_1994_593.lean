import PlLaw.Ext

/-! DU/1994/593: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_593
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1994/396" => .obowiazujacy
  | "DU/1994/593" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2015/1659" => .uchylony
  | "DU/2017/1369" => .uchylony
  | "DU/2017/1523" => .uchylony
  | "DU/2017/201" => .uchylony
  | "DU/2017/2451" => .obowiazujacy
  | "DU/2017/935" => .obowiazujacy
  | "DU/2018/121" => .uchylony
  | "DU/2018/50" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/935"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1994/593"⟩, ⟨1, "DU/2017/935"⟩, ⟨4, "DU/1997/926"⟩, ⟨4, "DU/1960/168"⟩, ⟨53, "DU/2017/1370"⟩, ⟨53, "DU/2017/2451"⟩, ⟨53, "DU/2002/1270"⟩, ⟨158, "DU/1964/296"⟩, ⟨166, "DU/2018/50"⟩, ⟨166, "DU/1997/741"⟩, ⟨180, "DU/1960/168"⟩, ⟨217, "DU/1994/396"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨0, "DU/2015/1659"⟩, ⟨4, "DU/2017/201"⟩, ⟨53, "DU/2017/1369"⟩, ⟨166, "DU/2018/121"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_593

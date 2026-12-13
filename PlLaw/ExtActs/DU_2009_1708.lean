import PlLaw.Ext

/-! DU/2009/1708: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1708
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1934/32" => .uchylony
  | "DU/1950/458" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1980/18" => .obowiazujacy
  | "DU/1989/158" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2005/2000" => .uchylony
  | "DU/2005/267" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1600" => .obowiazujacy
  | "DU/2008/857" => .uchylony
  | "DU/2009/1323" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨48, "DU/1997/152"⟩, ⟨67, "DU/1997/152"⟩, ⟨89, "DU/1974/141"⟩, ⟨111, "DU/1997/553"⟩, ⟨165, "DU/1960/168"⟩, ⟨166, "DU/2006/1600"⟩, ⟨166, "DU/1980/18"⟩, ⟨212, "DU/1997/152"⟩, ⟨221, "DU/1997/152"⟩, ⟨318, "DU/1997/152"⟩, ⟨371, "DU/2005/565"⟩, ⟨430, "DU/1999/636"⟩, ⟨439, "DU/2001/1198"⟩, ⟨571, "DU/1997/152"⟩, ⟨627, "DU/1997/555"⟩, ⟨634, "DU/1997/152"⟩, ⟨641, "DU/1997/555"⟩, ⟨644, "DU/1997/555"⟩, ⟨656, "DU/1997/555"⟩, ⟨659, "DU/1997/555"⟩, ⟨716, "DU/1997/555"⟩, ⟨723, "DU/1997/555"⟩, ⟨725, "DU/1997/555"⟩, ⟨741, "DU/1997/152"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨48, "DU/2008/857"⟩, ⟨89, "DU/1998/94"⟩, ⟨165, "DU/2000/1071"⟩, ⟨166, "DU/2005/2000"⟩, ⟨166, "DU/2009/1323"⟩, ⟨413, "DU/1950/458"⟩, ⟨413, "DU/1934/32"⟩, ⟨430, "DU/2005/267"⟩, ⟨741, "DU/2008/857"⟩, ⟨764, "DU/1989/158"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1708

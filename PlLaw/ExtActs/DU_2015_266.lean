import PlLaw.Ext

/-! DU/2015/266: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_266
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2004/95" => .obowiazujacy
  | "DU/2005/289" => .uchylony
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2021/36" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2004/95"⟩, ⟨10, "DU/2001/1381"⟩, ⟨21, "DU/1997/724"⟩, ⟨22, "DU/2021/36"⟩, ⟨23, "DU/2004/880"⟩, ⟨35, "DU/2018/1668"⟩, ⟨36, "DU/2018/1668"⟩, ⟨42, "DU/2006/1225"⟩, ⟨55, "DU/1997/724"⟩, ⟨84, "DU/1997/724"⟩, ⟨196, "DU/2004/95"⟩, ⟨264, "DU/1997/724"⟩, ⟨316, "DU/2018/1668"⟩, ⟨334, "DU/1960/168"⟩, ⟨336, "DU/1960/168"⟩, ⟨348, "DU/2018/1668"⟩, ⟨401, "DU/1994/83"⟩, ⟨401, "DU/2001/508"⟩, ⟨412, "DU/1960/168"⟩, ⟨415, "DU/1960/168"⟩, ⟨422, "DU/1974/141"⟩, ⟨424, "DU/1960/168"⟩, ⟨466, "DU/2004/880"⟩, ⟨584, "DU/2004/287"⟩, ⟨598, "DU/1974/141"⟩, ⟨628, "DU/2004/287"⟩, ⟨680, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨716, "DU/2005/289"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_266

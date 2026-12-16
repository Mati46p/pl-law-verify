import PlLaw.Ext

/-! DU/1933/311: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1933_311
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1933/311" => .obowiazujacy
  | "DU/1959/62" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2017/1523" => .uchylony
  | "DU/2017/681" => .obowiazujacy
  | "DU/2017/912" => .uchylony
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2032" => .uchylony
  | "DU/2018/2067" => .uchylony
  | "DU/2018/2096" => .uchylony
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2018/369" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2243"⟩, ⟨0, "DU/2017/681"⟩, ⟨0, "DU/2018/369"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1933/311"⟩, ⟨1, "DU/2018/369"⟩, ⟨25, "DU/2018/1669"⟩, ⟨25, "DU/1959/62"⟩, ⟨25, "DU/1998/1016"⟩, ⟨37, "DU/2003/1568"⟩, ⟨63, "DU/1960/168"⟩, ⟨71, "DU/1959/62"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨25, "DU/2017/912"⟩, ⟨25, "DU/2018/2032"⟩, ⟨37, "DU/2018/2067"⟩, ⟨63, "DU/2018/2096"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1933_311

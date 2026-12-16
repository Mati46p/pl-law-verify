import PlLaw.Ext

/-! DU/2009/619: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_619
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/619" => .obowiazujacy
  | "DU/2018/466" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/2325" => .uchylony
  | "DU/2020/2261" => .obowiazujacy
  | "DU/2020/2299" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/159" => .obowiazujacy
  | "DU/2021/305" => .uchylony
  | "DU/2021/54" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2019/2020"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2009/619"⟩, ⟨1, "DU/2019/2020"⟩, ⟨57, "DU/2019/2019"⟩, ⟨99, "DU/2019/2019"⟩, ⟨106, "DU/1960/168"⟩, ⟨113, "DU/1960/168"⟩, ⟨114, "DU/1960/168"⟩, ⟨116, "DU/1960/168"⟩, ⟨124, "DU/2020/2299"⟩, ⟨124, "DU/2020/2320"⟩, ⟨124, "DU/2021/54"⟩, ⟨124, "DU/2021/159"⟩, ⟨124, "DU/2002/1270"⟩, ⟨134, "DU/1964/93"⟩, ⟨136, "DU/2020/2261"⟩, ⟨136, "DU/1989/104"⟩, ⟨225, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/466"⟩, ⟨124, "DU/2019/2325"⟩, ⟨225, "DU/2021/305"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_619

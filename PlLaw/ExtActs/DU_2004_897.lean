import PlLaw.Ext

/-! DU/2004/897: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_897
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1446" => .uchylony
  | "DU/2001/1797" => .uchylony
  | "DU/2001/471" => .obowiazujacy
  | "DU/2002/937" => .uchylony
  | "DU/2003/1853" => .uchylony
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/897" => .obowiazujacy
  | "DU/2015/1160" => .obowiazujacy
  | "DU/2017/623" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/2651" => .uchylony
  | "DU/2022/381" => .uchylony
  | "DU/2023/287" => .uchylony
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/430" => .uchylony
  | "DU/2023/588" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/412"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2004/897"⟩, ⟨1, "DU/2023/412"⟩, ⟨8, "DU/2023/803"⟩, ⟨8, "DU/1960/168"⟩, ⟨10, "DU/1960/168"⟩, ⟨11, "DU/1960/168"⟩, ⟨159, "DU/2023/412"⟩, ⟨159, "DU/2004/386"⟩, ⟨160, "DU/2023/588"⟩, ⟨160, "DU/2017/623"⟩, ⟨183, "DU/2015/1160"⟩, ⟨183, "DU/2001/471"⟩, ⟨197, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/381"⟩, ⟨8, "DU/2023/775"⟩, ⟨159, "DU/2023/287"⟩, ⟨160, "DU/2023/430"⟩, ⟨197, "DU/2022/2651"⟩, ⟨206, "DU/2001/1446"⟩, ⟨206, "DU/2001/1797"⟩, ⟨206, "DU/2002/937"⟩, ⟨206, "DU/2003/1853"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_897

import PlLaw.Ext

/-! DU/2021/2262: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2262
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/897" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2017/67" => .uchylony
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2019/2019"⟩, ⟨9, "DU/2007/331"⟩, ⟨10, "DU/1994/591"⟩, ⟨52, "DU/2000/983"⟩, ⟨53, "DU/2003/2221"⟩, ⟨54, "DU/2004/386"⟩, ⟨55, "DU/2004/897"⟩, ⟨56, "DU/1993/211"⟩, ⟨78, "DU/2011/654"⟩, ⟨95, "DU/1960/168"⟩, ⟨105, "DU/1960/168"⟩, ⟨159, "DU/2018/646"⟩, ⟨167, "DU/1960/168"⟩, ⟨168, "DU/1964/296"⟩, ⟨185, "DU/1960/168"⟩, ⟨208, "DU/1993/211"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨276, "DU/2017/67"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2262

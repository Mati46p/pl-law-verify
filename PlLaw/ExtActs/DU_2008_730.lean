import PlLaw.Ext

/-! DU/2008/730: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_730
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2005/1484" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/723" => .uchylony
  | "DU/2008/730" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/818" => .obowiazujacy
  | "DU/2021/1057" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2106" => .obowiazujacy
  | "DU/2021/217" => .uchylony
  | "DU/2021/2439" => .uchylony
  | "DU/2021/706" => .uchylony
  | "DU/2021/743" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/574" => .uchylony
  | "DU/2022/807" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/1079"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2008/730"⟩, ⟨1, "DU/2022/1079"⟩, ⟨9, "DU/2018/1668"⟩, ⟨15, "DU/2018/1668"⟩, ⟨21, "DU/2018/1668"⟩, ⟨26, "DU/2021/2105"⟩, ⟨26, "DU/2021/2106"⟩, ⟨26, "DU/2022/1488"⟩, ⟨26, "DU/1994/591"⟩, ⟨39, "DU/2022/807"⟩, ⟨39, "DU/2004/1291"⟩, ⟨50, "DU/2004/1291"⟩, ⟨54, "DU/2020/818"⟩, ⟨54, "DU/2014/1146"⟩, ⟨65, "DU/2014/1146"⟩, ⟨66, "DU/2004/1291"⟩, ⟨87, "DU/2004/1291"⟩, ⟨89, "DU/2004/1291"⟩, ⟨128, "DU/1997/939"⟩, ⟨129, "DU/1997/939"⟩, ⟨200, "DU/2022/1079"⟩, ⟨200, "DU/2022/1846"⟩, ⟨200, "DU/2006/1658"⟩, ⟨235, "DU/2014/1146"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/706"⟩, ⟨9, "DU/2022/574"⟩, ⟨26, "DU/2021/217"⟩, ⟨39, "DU/2021/743"⟩, ⟨128, "DU/2021/2439"⟩, ⟨200, "DU/2021/1057"⟩, ⟨240, "DU/2005/1484"⟩, ⟨241, "DU/2005/1484"⟩, ⟨243, "DU/2005/1484"⟩, ⟨244, "DU/2005/1484"⟩, ⟨245, "DU/2005/1484"⟩, ⟨281, "DU/2005/1484"⟩, ⟨283, "DU/2005/1484"⟩, ⟨283, "DU/2006/723"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_730

import PlLaw.Ext

/-! DU/2005/1411: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1411
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1995/682" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/1411" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2016/922" => .uchylony
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/2134" => .uchylony
  | "DU/2022/1555" => .uchylony
  | "DU/2022/1657" => .uchylony
  | "DU/2022/1731" => .uchylony
  | "DU/2022/1733" => .obowiazujacy
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/2674" => .obowiazujacy
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2022/2731" => .obowiazujacy
  | "DU/2022/2770" => .obowiazujacy
  | "DU/2022/498" => .uchylony
  | "DU/2022/633" => .uchylony
  | "DU/2023/605" => .obowiazujacy
  | "DU/2023/650" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/2280"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2005/1411"⟩, ⟨1, "DU/2022/2280"⟩, ⟨12, "DU/1960/168"⟩, ⟨39, "DU/2011/654"⟩, ⟨80, "DU/2022/1733"⟩, ⟨80, "DU/2022/2731"⟩, ⟨80, "DU/2022/2770"⟩, ⟨80, "DU/2023/605"⟩, ⟨80, "DU/2023/650"⟩, ⟨80, "DU/1997/152"⟩, ⟨96, "DU/2010/618"⟩, ⟨127, "DU/1997/152"⟩, ⟨156, "DU/2022/2280"⟩, ⟨156, "DU/2022/2705"⟩, ⟨156, "DU/2023/650"⟩, ⟨156, "DU/2011/657"⟩, ⟨167, "DU/1997/152"⟩, ⟨170, "DU/1997/152"⟩, ⟨350, "DU/2018/138"⟩, ⟨350, "DU/2018/723"⟩, ⟨371, "DU/1964/93"⟩, ⟨570, "DU/2022/2280"⟩, ⟨570, "DU/2022/2674"⟩, ⟨570, "DU/2022/2705"⟩, ⟨570, "DU/2022/2770"⟩, ⟨570, "DU/2023/605"⟩, ⟨570, "DU/2008/1570"⟩, ⟨638, "DU/2008/1570"⟩, ⟨647, "DU/2010/618"⟩, ⟨673, "DU/2022/2280"⟩, ⟨883, "DU/1997/554"⟩, ⟨883, "DU/1997/661"⟩, ⟨883, "DU/2000/1268"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/2134"⟩, ⟨39, "DU/2022/633"⟩, ⟨80, "DU/2022/1731"⟩, ⟨96, "DU/2022/498"⟩, ⟨156, "DU/2022/1555"⟩, ⟨350, "DU/2016/922"⟩, ⟨350, "DU/1997/883"⟩, ⟨570, "DU/2022/1657"⟩, ⟨883, "DU/1995/682"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1411

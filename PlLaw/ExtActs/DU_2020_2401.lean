import PlLaw.Ext

/-! DU/2020/2401: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_2401
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/179" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2015/1994" => .obowiazujacy
  | "DU/2017/1473" => .obowiazujacy
  | "DU/2018/1115" => .obowiazujacy
  | "DU/2018/1532" => .obowiazujacy
  | "DU/2019/399" => .obowiazujacy
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2020/1493" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/179"⟩, ⟨1, "DU/1997/152"⟩, ⟨24, "DU/2004/2135"⟩, ⟨35, "DU/2006/1410"⟩, ⟨56, "DU/2008/1570"⟩, ⟨62, "DU/2009/1708"⟩, ⟨67, "DU/2011/654"⟩, ⟨74, "DU/2011/657"⟩, ⟨82, "DU/2011/696"⟩, ⟨96, "DU/2011/1039"⟩, ⟨101, "DU/2015/1994"⟩, ⟨102, "DU/2017/1473"⟩, ⟨105, "DU/2018/1115"⟩, ⟨119, "DU/2018/1532"⟩, ⟨122, "DU/2019/399"⟩, ⟨127, "DU/2020/374"⟩, ⟨130, "DU/2020/1291"⟩, ⟨134, "DU/2004/2135"⟩, ⟨135, "DU/2011/1039"⟩, ⟨136, "DU/2011/1039"⟩, ⟨139, "DU/2018/1532"⟩, ⟨141, "DU/2020/374"⟩, ⟨142, "DU/2020/374"⟩, ⟨143, "DU/2020/1493"⟩, ⟨147, "DU/2007/589"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨23, "DU/2001/1083"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_2401

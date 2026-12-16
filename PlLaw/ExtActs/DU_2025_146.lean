import PlLaw.Ext

/-! DU/2025/146: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_146
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2014/1585" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2018/1130" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2025/146" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2000/1252"⟩, ⟨12, "DU/1997/939"⟩, ⟨14, "DU/2011/715"⟩, ⟨26, "DU/1997/939"⟩, ⟨30, "DU/2011/715"⟩, ⟨34, "DU/1997/939"⟩, ⟨37, "DU/1964/93"⟩, ⟨47, "DU/1997/939"⟩, ⟨54, "DU/1997/939"⟩, ⟨55, "DU/1997/939"⟩, ⟨64, "DU/2004/1546"⟩, ⟨133, "DU/2005/565"⟩, ⟨250, "DU/1964/93"⟩, ⟨250, "DU/1997/939"⟩, ⟨414, "DU/2018/646"⟩, ⟨422, "DU/2005/565"⟩, ⟨474, "DU/1997/939"⟩, ⟨476, "DU/2018/723"⟩, ⟨479, "DU/2006/1119"⟩, ⟨493, "DU/2001/1148"⟩, ⟨494, "DU/1997/939"⟩, ⟨498, "DU/2025/146"⟩, ⟨503, "DU/2003/1152"⟩, ⟨504, "DU/2004/1546"⟩, ⟨511, "DU/2005/1537"⟩, ⟨514, "DU/2005/1538"⟩, ⟨518, "DU/2005/1539"⟩, ⟨520, "DU/2000/1037"⟩, ⟨521, "DU/2006/1119"⟩, ⟨522, "DU/2025/146"⟩, ⟨523, "DU/2022/1488"⟩, ⟨523, "DU/2011/715"⟩, ⟨526, "DU/2011/715"⟩, ⟨526, "DU/2017/819"⟩, ⟨535, "DU/2023/1723"⟩, ⟨536, "DU/2012/855"⟩, ⟨537, "DU/2004/1546"⟩, ⟨544, "DU/2005/1539"⟩, ⟨545, "DU/2011/715"⟩, ⟨548, "DU/2011/1175"⟩, ⟨549, "DU/2014/1585"⟩, ⟨550, "DU/2015/1348"⟩, ⟨552, "DU/2025/146"⟩, ⟨554, "DU/2023/1843"⟩, ⟨559, "DU/2015/1513"⟩, ⟨568, "DU/2015/1844"⟩, ⟨573, "DU/2016/996"⟩, ⟨583, "DU/2017/819"⟩, ⟨584, "DU/2018/723"⟩, ⟨585, "DU/2025/146"⟩, ⟨587, "DU/1920/178"⟩, ⟨589, "DU/2018/1130"⟩, ⟨601, "DU/2005/1538"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨543, "DU/1995/18"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_146

import PlLaw.Ext

/-! DU/2018/2399: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2399
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2017/1978" => .uchylony
  | "DU/2017/2067" => .uchylony
  | "DU/2017/2365" => .uchylony
  | "DU/2018/1109" => .uchylony
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1542" => .uchylony
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1869" => .uchylony
  | "DU/2018/1987" => .uchylony
  | "DU/2018/2094" => .uchylony
  | "DU/2018/2104" => .uchylony
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2387" => .uchylony
  | "DU/2018/430" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | "DU/2018/928" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/179"⟩, ⟨5, "DU/1990/462"⟩, ⟨11, "DU/1990/461"⟩, ⟨14, "DU/1997/555"⟩, ⟨15, "DU/1997/779"⟩, ⟨22, "DU/2018/650"⟩, ⟨22, "DU/2018/1544"⟩, ⟨22, "DU/2001/1353"⟩, ⟨31, "DU/2018/2245"⟩, ⟨31, "DU/2002/676"⟩, ⟨39, "DU/2018/1669"⟩, ⟨39, "DU/2003/1176"⟩, ⟨42, "DU/2018/650"⟩, ⟨42, "DU/2018/1544"⟩, ⟨42, "DU/2018/1669"⟩, ⟨42, "DU/2006/709"⟩, ⟨45, "DU/2006/708"⟩, ⟨56, "DU/2018/1669"⟩, ⟨56, "DU/2018/2245"⟩, ⟨56, "DU/2010/523"⟩, ⟨60, "DU/2013/1650"⟩, ⟨64, "DU/2018/138"⟩, ⟨75, "DU/2018/729"⟩, ⟨75, "DU/2018/1669"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2067"⟩, ⟨5, "DU/2017/2365"⟩, ⟨11, "DU/2018/1869"⟩, ⟨14, "DU/2018/1987"⟩, ⟨15, "DU/2018/928"⟩, ⟨22, "DU/2018/430"⟩, ⟨31, "DU/2018/2387"⟩, ⟨39, "DU/2018/1109"⟩, ⟨42, "DU/2017/1978"⟩, ⟨45, "DU/2018/2104"⟩, ⟨56, "DU/2018/1542"⟩, ⟨60, "DU/2018/2094"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2399

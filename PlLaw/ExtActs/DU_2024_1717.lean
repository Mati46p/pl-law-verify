import PlLaw.Ext

/-! DU/2024/1717: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1717
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/906" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/1897" => .uchylony
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1640" => .uchylony
  | "DU/2023/1983" => .uchylony
  | "DU/2023/2805" => .uchylony
  | "DU/2023/511" => .obowiazujacy
  | "DU/2024/1087" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1145" => .uchylony
  | "DU/2024/1190" => .uchylony
  | "DU/2024/1199" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1275" => .uchylony
  | "DU/2024/1286" => .uchylony
  | "DU/2024/1443" => .uchylony
  | "DU/2024/145" => .uchylony
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/1530" => .uchylony
  | "DU/2024/1557" => .uchylony
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1635" => .obowiazujacy
  | "DU/2024/324" => .uchylony
  | "DU/2024/340" => .uchylony
  | "DU/2024/399" => .uchylony
  | "DU/2024/654" => .uchylony
  | "DU/2024/862" => .obowiazujacy
  | "DU/2024/915" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2024/1473"⟩, ⟨0, "DU/2024/1635"⟩, ⟨0, "DU/2011/1385"⟩, ⟨60, "DU/2024/1221"⟩, ⟨77, "DU/1990/179"⟩, ⟨78, "DU/1990/462"⟩, ⟨79, "DU/2024/1473"⟩, ⟨79, "DU/1991/400"⟩, ⟨80, "DU/1992/86"⟩, ⟨81, "DU/1996/622"⟩, ⟨82, "DU/2024/1222"⟩, ⟨82, "DU/1997/741"⟩, ⟨85, "DU/2024/1473"⟩, ⟨85, "DU/2001/906"⟩, ⟨110, "DU/2002/558"⟩, ⟨113, "DU/2005/565"⟩, ⟨114, "DU/2024/862"⟩, ⟨114, "DU/2006/1658"⟩, ⟨117, "DU/2024/1572"⟩, ⟨117, "DU/2009/1240"⟩, ⟨118, "DU/2024/467"⟩, ⟨118, "DU/2024/1222"⟩, ⟨118, "DU/2012/1529"⟩, ⟨119, "DU/2024/1473"⟩, ⟨119, "DU/2024/1572"⟩, ⟨119, "DU/2018/2161"⟩, ⟨133, "DU/2024/1089"⟩, ⟨133, "DU/2024/1222"⟩, ⟨133, "DU/2024/1473"⟩, ⟨133, "DU/2020/374"⟩, ⟨134, "DU/2022/1079"⟩, ⟨135, "DU/2023/511"⟩, ⟨138, "DU/2023/1234"⟩, ⟨141, "DU/2024/1473"⟩, ⟨158, "DU/2002/558"⟩, ⟨169, "DU/2024/1572"⟩, ⟨176, "DU/2009/700"⟩, ⟨177, "DU/2024/1199"⟩, ⟨177, "DU/2015/1265"⟩, ⟨178, "DU/2023/1113"⟩, ⟨182, "DU/2024/1089"⟩, ⟨182, "DU/2024/1473"⟩, ⟨182, "DU/2017/1566"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/654"⟩, ⟨17, "DU/2004/1001"⟩, ⟨60, "DU/2004/1800"⟩, ⟨61, "DU/2004/1800"⟩, ⟨77, "DU/2024/145"⟩, ⟨78, "DU/2024/915"⟩, ⟨79, "DU/2024/1443"⟩, ⟨80, "DU/2023/2805"⟩, ⟨81, "DU/2024/399"⟩, ⟨82, "DU/2024/1145"⟩, ⟨85, "DU/2024/1190"⟩, ⟨110, "DU/2017/1897"⟩, ⟨113, "DU/2024/1557"⟩, ⟨114, "DU/2024/324"⟩, ⟨117, "DU/2024/1530"⟩, ⟨118, "DU/2023/1640"⟩, ⟨119, "DU/2023/1983"⟩, ⟨133, "DU/2024/340"⟩, ⟨138, "DU/2024/1275"⟩, ⟨176, "DU/2024/1286"⟩, ⟨182, "DU/2024/1087"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1717

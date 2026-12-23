import PlLaw.Ext

/-! DU/2024/928: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_928
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2014/932" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2018/1914" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/164" => .uchylony
  | "DU/2020/344" => .uchylony
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/945" => .uchylony
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1218" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1058" => .uchylony
  | "DU/2023/1280" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1524" => .obowiazujacy
  | "DU/2023/1605" => .uchylony
  | "DU/2023/1634" => .uchylony
  | "DU/2023/1705" => .obowiazujacy
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/1834" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/1963" => .obowiazujacy
  | "DU/2024/107" => .uchylony
  | "DU/2024/17" => .uchylony
  | "DU/2024/248" => .uchylony
  | "DU/2024/307" => .uchylony
  | "DU/2024/566" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/594" => .uchylony
  | "DU/2024/609" => .uchylony
  | "DU/2024/721" => .obowiazujacy
  | "DU/2024/812" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/928" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/1997/553"⟩, ⟨21, "DU/2023/1524"⟩, ⟨21, "DU/2021/1641"⟩, ⟨60, "DU/2023/1429"⟩, ⟨60, "DU/2023/1834"⟩, ⟨60, "DU/1994/214"⟩, ⟨61, "DU/2024/834"⟩, ⟨61, "DU/2022/655"⟩, ⟨69, "DU/2023/1720"⟩, ⟨69, "DU/2022/1218"⟩, ⟨69, "DU/2019/2019"⟩, ⟨69, "DU/2014/932"⟩, ⟨70, "DU/2002/676"⟩, ⟨71, "DU/2002/676"⟩, ⟨86, "DU/1983/173"⟩, ⟨131, "DU/2024/878"⟩, ⟨131, "DU/1974/141"⟩, ⟨171, "DU/2002/1204"⟩, ⟨190, "DU/2024/721"⟩, ⟨190, "DU/1990/95"⟩, ⟨190, "DU/1998/578"⟩, ⟨190, "DU/1998/576"⟩, ⟨193, "DU/2007/331"⟩, ⟨222, "DU/2024/928"⟩, ⟨222, "DU/1987/123"⟩, ⟨230, "DU/2023/1705"⟩, ⟨230, "DU/2023/1860"⟩, ⟨230, "DU/2002/1270"⟩, ⟨241, "DU/1960/168"⟩, ⟨242, "DU/1960/168"⟩, ⟨337, "DU/2005/565"⟩, ⟨354, "DU/1960/168"⟩, ⟨365, "DU/2018/1914"⟩, ⟨365, "DU/1984/24"⟩, ⟨376, "DU/2023/1963"⟩, ⟨376, "DU/2001/1148"⟩, ⟨378, "DU/1987/123"⟩, ⟨381, "DU/2015/1255"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨18, "DU/2024/17"⟩, ⟨60, "DU/2023/1280"⟩, ⟨61, "DU/2024/248"⟩, ⟨69, "DU/2023/1605"⟩, ⟨70, "DU/2024/812"⟩, ⟨86, "DU/2020/164"⟩, ⟨131, "DU/2023/1465"⟩, ⟨171, "DU/2020/344"⟩, ⟨190, "DU/2024/609"⟩, ⟨190, "DU/2024/107"⟩, ⟨190, "DU/2024/566"⟩, ⟨193, "DU/2024/594"⟩, ⟨222, "DU/2023/1058"⟩, ⟨230, "DU/2023/1634"⟩, ⟨241, "DU/2024/572"⟩, ⟨337, "DU/2024/307"⟩, ⟨376, "DU/2022/1124"⟩, ⟨378, "DU/2023/1058"⟩, ⟨381, "DU/2021/945"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_928

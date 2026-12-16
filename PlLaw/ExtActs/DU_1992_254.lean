import PlLaw.Ext

/-! DU/1992/254: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1992_254
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/436" => .uchylony
  | "DU/1959/70" => .uchylony
  | "DU/1960/64" => .uchylony
  | "DU/1967/220" => .uchylony
  | "DU/1970/134" => .uchylony
  | "DU/1970/35" => .uchylony
  | "DU/1972/341" => .uchylony
  | "DU/1973/89" => .uchylony
  | "DU/1974/117" => .obowiazujacy
  | "DU/1974/319" => .uchylony
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1983/139" => .uchylony
  | "DU/1983/210" => .uchylony
  | "DU/1984/149" => .uchylony
  | "DU/1985/170" => .uchylony
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/194" => .uchylony
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/453" => .uchylony
  | "DU/1991/461" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/492" => .uchylony
  | "DU/1991/75" => .obowiazujacy
  | "DU/1992/16" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/31" => .uchylony
  | "DU/1992/85" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1997/591" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2005/10" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/295" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1339" => .uchylony
  | "DU/2022/2039" => .obowiazujacy
  | "DU/2022/2201" => .uchylony
  | "DU/2023/1100" => .uchylony
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1575" => .obowiazujacy
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1718" => .obowiazujacy
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/2005" => .obowiazujacy
  | "DU/2023/2112" => .uchylony
  | "DU/2023/2424" => .uchylony
  | "DU/2023/2778" => .uchylony
  | "DU/2023/615" => .uchylony
  | "DU/2023/900" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1992/254"⟩, ⟨1, "DU/2023/1720"⟩, ⟨2, "DU/2023/1575"⟩, ⟨4, "DU/2023/1720"⟩, ⟨5, "DU/2023/1575"⟩, ⟨17, "DU/2011/13"⟩, ⟨35, "DU/2016/1947"⟩, ⟨61, "DU/2005/10"⟩, ⟨61, "DU/2005/11"⟩, ⟨64, "DU/2014/1863"⟩, ⟨84, "DU/2023/1672"⟩, ⟨84, "DU/2023/1718"⟩, ⟨84, "DU/2023/2005"⟩, ⟨84, "DU/2017/59"⟩, ⟨93, "DU/1974/117"⟩, ⟨94, "DU/2022/2039"⟩, ⟨94, "DU/1991/75"⟩, ⟨95, "DU/2011/1203"⟩, ⟨96, "DU/2023/1234"⟩, ⟨96, "DU/1996/350"⟩, ⟨111, "DU/2001/1371"⟩, ⟨125, "DU/1989/192"⟩, ⟨126, "DU/1989/178"⟩, ⟨126, "DU/1989/192"⟩, ⟨127, "DU/1992/174"⟩, ⟨130, "DU/1982/19"⟩, ⟨131, "DU/1982/214"⟩, ⟨132, "DU/1991/464"⟩, ⟨133, "DU/1990/179"⟩, ⟨133, "DU/1991/461"⟩, ⟨134, "DU/1991/461"⟩, ⟨136, "DU/1990/462"⟩, ⟨137, "DU/1991/400"⟩, ⟨137, "DU/1992/86"⟩, ⟨138, "DU/1991/444"⟩, ⟨138, "DU/1992/85"⟩, ⟨140, "DU/1991/425"⟩, ⟨140, "DU/1992/113"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/295"⟩, ⟨17, "DU/2023/2778"⟩, ⟨35, "DU/2023/615"⟩, ⟨64, "DU/2023/2424"⟩, ⟨84, "DU/2023/900"⟩, ⟨93, "DU/2023/1100"⟩, ⟨95, "DU/2023/2112"⟩, ⟨96, "DU/2022/1339"⟩, ⟨111, "DU/2022/2201"⟩, ⟨119, "DU/1997/591"⟩, ⟨124, "DU/1983/210"⟩, ⟨124, "DU/1959/70"⟩, ⟨125, "DU/1984/149"⟩, ⟨125, "DU/1991/422"⟩, ⟨125, "DU/1991/453"⟩, ⟨125, "DU/1959/436"⟩, ⟨126, "DU/1970/35"⟩, ⟨126, "DU/1973/89"⟩, ⟨126, "DU/1974/319"⟩, ⟨126, "DU/1960/64"⟩, ⟨127, "DU/1992/16"⟩, ⟨127, "DU/1967/220"⟩, ⟨128, "DU/1992/31"⟩, ⟨128, "DU/1970/134"⟩, ⟨129, "DU/1983/139"⟩, ⟨129, "DU/1972/341"⟩, ⟨132, "DU/1991/194"⟩, ⟨132, "DU/1985/170"⟩, ⟨133, "DU/1991/422"⟩, ⟨134, "DU/1990/180"⟩, ⟨134, "DU/1991/422"⟩, ⟨135, "DU/1990/385"⟩, ⟨136, "DU/1991/422"⟩, ⟨139, "DU/1991/492"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1992_254

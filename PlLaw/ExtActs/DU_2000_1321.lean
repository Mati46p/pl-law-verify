import PlLaw.Ext

/-! DU/2000/1321: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1321
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1987/202" => .uchylony
  | "DU/1991/493" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2136" => .obowiazujacy
  | "DU/2020/1339" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/344" => .uchylony
  | "DU/2022/470" => .uchylony
  | "DU/2023/1047" => .uchylony
  | "DU/2023/1251" => .uchylony
  | "DU/2023/1394" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1436" => .uchylony
  | "DU/2023/1506" => .obowiazujacy
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1622" => .uchylony
  | "DU/2023/1640" => .uchylony
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1681" => .obowiazujacy
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2023/742" => .uchylony
  | "DU/2023/807" => .uchylony
  | "DU/2023/875" => .uchylony
  | "DU/2023/919" => .obowiazujacy
  | "DU/2024/1006" => .uchylony
  | "DU/2024/1045" => .uchylony
  | "DU/2024/266" => .uchylony
  | "DU/2024/307" => .uchylony
  | "DU/2024/317" => .obowiazujacy
  | "DU/2024/643" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/87" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/834"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2000/1321"⟩, ⟨1, "DU/2024/834"⟩, ⟨34, "DU/1960/168"⟩, ⟨35, "DU/1960/168"⟩, ⟨36, "DU/1960/168"⟩, ⟨37, "DU/1960/168"⟩, ⟨38, "DU/1960/168"⟩, ⟨62, "DU/2018/649"⟩, ⟨71, "DU/2005/565"⟩, ⟨120, "DU/2024/643"⟩, ⟨120, "DU/2011/1367"⟩, ⟨182, "DU/1999/1063"⟩, ⟨201, "DU/1997/553"⟩, ⟨204, "DU/2023/1429"⟩, ⟨204, "DU/2023/1672"⟩, ⟨204, "DU/2024/834"⟩, ⟨204, "DU/2024/858"⟩, ⟨204, "DU/1998/1118"⟩, ⟨288, "DU/2023/1597"⟩, ⟨288, "DU/2023/1681"⟩, ⟨288, "DU/2023/1762"⟩, ⟨288, "DU/2024/834"⟩, ⟨288, "DU/2015/478"⟩, ⟨289, "DU/2024/834"⟩, ⟨289, "DU/2024/859"⟩, ⟨289, "DU/1997/348"⟩, ⟨290, "DU/2023/1394"⟩, ⟨290, "DU/2023/1506"⟩, ⟨290, "DU/2023/1681"⟩, ⟨290, "DU/2024/834"⟩, ⟨290, "DU/2018/317"⟩, ⟨291, "DU/2024/317"⟩, ⟨291, "DU/2016/961"⟩, ⟨295, "DU/1991/493"⟩, ⟨296, "DU/2018/1668"⟩, ⟨345, "DU/1964/93"⟩, ⟨383, "DU/2011/1367"⟩, ⟨388, "DU/1997/602"⟩, ⟨389, "DU/1997/348"⟩, ⟨390, "DU/2018/317"⟩, ⟨391, "DU/2018/317"⟩, ⟨392, "DU/2018/317"⟩, ⟨397, "DU/2020/1339"⟩, ⟨398, "DU/2023/919"⟩, ⟨446, "DU/2019/2136"⟩, ⟨446, "DU/2000/306"⟩, ⟨475, "DU/2024/467"⟩, ⟨475, "DU/2012/1529"⟩, ⟨475, "DU/2020/2320"⟩, ⟨544, "DU/2002/1204"⟩, ⟨566, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1622"⟩, ⟨62, "DU/2022/470"⟩, ⟨71, "DU/2024/307"⟩, ⟨182, "DU/2023/807"⟩, ⟨204, "DU/2023/1251"⟩, ⟨288, "DU/2023/1436"⟩, ⟨289, "DU/2024/266"⟩, ⟨290, "DU/2023/875"⟩, ⟨290, "DU/2024/1006"⟩, ⟨295, "DU/2024/87"⟩, ⟨296, "DU/2023/742"⟩, ⟨388, "DU/2023/1047"⟩, ⟨475, "DU/2023/1640"⟩, ⟨475, "DU/2024/1045"⟩, ⟨544, "DU/2020/344"⟩, ⟨555, "DU/1987/202"⟩, ⟨581, "DU/1987/202"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1321

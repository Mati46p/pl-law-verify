import PlLaw.Ext

/-! DU/2018/647: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_647
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2019/848" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2022/2754" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/2023/1234"⟩, ⟨22, "DU/2019/848"⟩, ⟨25, "DU/2005/565"⟩, ⟨26, "DU/2005/565"⟩, ⟨28, "DU/2018/646"⟩, ⟨37, "DU/1995/439"⟩, ⟨38, "DU/2020/2320"⟩, ⟨65, "DU/2018/1629"⟩, ⟨72, "DU/2018/1629"⟩, ⟨84, "DU/1995/439"⟩, ⟨98, "DU/1998/887"⟩, ⟨99, "DU/1998/887"⟩, ⟨100, "DU/1995/702"⟩, ⟨101, "DU/1991/350"⟩, ⟨101, "DU/1998/930"⟩, ⟨101, "DU/1994/591"⟩, ⟨112, "DU/1964/59"⟩, ⟨113, "DU/1964/59"⟩, ⟨116, "DU/2005/565"⟩, ⟨119, "DU/2012/1529"⟩, ⟨125, "DU/2018/649"⟩, ⟨132, "DU/2018/646"⟩, ⟨137, "DU/2018/649"⟩, ⟨152, "DU/2020/2320"⟩, ⟨178, "DU/2018/646"⟩, ⟨180, "DU/2018/646"⟩, ⟨182, "DU/2018/646"⟩, ⟨183, "DU/1960/168"⟩, ⟨192, "DU/1995/439"⟩, ⟨224, "DU/2018/1629"⟩, ⟨237, "DU/2000/580"⟩, ⟨248, "DU/2018/649"⟩, ⟨251, "DU/2013/1650"⟩, ⟨258, "DU/1960/168"⟩, ⟨325, "DU/1997/926"⟩, ⟨325, "DU/2016/1947"⟩, ⟨342, "DU/2018/1629"⟩, ⟨344, "DU/1989/92"⟩, ⟨345, "DU/1997/769"⟩, ⟨348, "DU/2018/1629"⟩, ⟨349, "DU/2018/1629"⟩, ⟨350, "DU/1989/92"⟩, ⟨376, "DU/2023/1234"⟩, ⟨379, "DU/1960/168"⟩, ⟨383, "DU/2021/1641"⟩, ⟨387, "DU/2021/1641"⟩, ⟨389, "DU/2022/2754"⟩, ⟨390, "DU/2025/620"⟩, ⟨406, "DU/2016/65"⟩, ⟨406, "DU/2018/649"⟩, ⟨407, "DU/2016/65"⟩, ⟨409, "DU/2002/1204"⟩, ⟨410, "DU/2004/535"⟩, ⟨419, "DU/2020/2320"⟩, ⟨420, "DU/2020/2320"⟩, ⟨421, "DU/1960/168"⟩, ⟨435, "DU/2016/65"⟩, ⟨437, "DU/2016/65"⟩, ⟨455, "DU/2005/565"⟩, ⟨456, "DU/2005/565"⟩, ⟨466, "DU/2023/1234"⟩, ⟨471, "DU/1960/168"⟩, ⟨476, "DU/2018/649"⟩, ⟨478, "DU/2012/1529"⟩, ⟨481, "DU/2018/650"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_647

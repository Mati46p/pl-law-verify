import PlLaw.Ext

/-! DU/2018/1130: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1130
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1936/283" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/398" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/1995/420" => .uchylony
  | "DU/1996/475" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2002/1068" => .obowiazujacy
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/1154" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/551" => .obowiazujacy
  | "DU/2006/1077" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/1206" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/1377" => .uchylony
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2025/146" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/1997/939"⟩, ⟨15, "DU/1997/939"⟩, ⟨16, "DU/1997/939"⟩, ⟨17, "DU/1997/939"⟩, ⟨18, "DU/1997/939"⟩, ⟨20, "DU/2005/1538"⟩, ⟨24, "DU/2004/1546"⟩, ⟨25, "DU/2004/1546"⟩, ⟨26, "DU/2004/1546"⟩, ⟨27, "DU/2004/1546"⟩, ⟨28, "DU/2004/1546"⟩, ⟨29, "DU/2004/1546"⟩, ⟨30, "DU/2004/1546"⟩, ⟨31, "DU/2004/1546"⟩, ⟨32, "DU/2004/1546"⟩, ⟨33, "DU/2011/715"⟩, ⟨34, "DU/2000/1252"⟩, ⟨35, "DU/2000/1252"⟩, ⟨36, "DU/2011/1175"⟩, ⟨37, "DU/2011/1175"⟩, ⟨38, "DU/2011/1175"⟩, ⟨39, "DU/2011/1175"⟩, ⟨40, "DU/2011/1175"⟩, ⟨41, "DU/2011/1175"⟩, ⟨42, "DU/2011/1175"⟩, ⟨43, "DU/2011/1175"⟩, ⟨44, "DU/2011/1175"⟩, ⟨46, "DU/2012/855"⟩, ⟨47, "DU/2012/855"⟩, ⟨48, "DU/2019/1572"⟩, ⟨49, "DU/2019/1572"⟩, ⟨50, "DU/1997/934"⟩, ⟨51, "DU/2003/1152"⟩, ⟨52, "DU/1994/398"⟩, ⟨53, "DU/2015/1844"⟩, ⟨54, "DU/2015/1844"⟩, ⟨55, "DU/2015/1844"⟩, ⟨56, "DU/2015/1844"⟩, ⟨57, "DU/2015/1844"⟩, ⟨58, "DU/2015/1844"⟩, ⟨59, "DU/2015/1844"⟩, ⟨60, "DU/2015/1844"⟩, ⟨61, "DU/2015/1844"⟩, ⟨62, "DU/2015/1844"⟩, ⟨63, "DU/2005/1538"⟩, ⟨64, "DU/2005/1538"⟩, ⟨65, "DU/2005/1538"⟩, ⟨66, "DU/2005/1538"⟩, ⟨67, "DU/2005/1538"⟩, ⟨68, "DU/2005/1538"⟩, ⟨69, "DU/2005/1538"⟩, ⟨70, "DU/2005/1538"⟩, ⟨71, "DU/2005/1538"⟩, ⟨72, "DU/2005/1538"⟩, ⟨73, "DU/2005/1538"⟩, ⟨78, "DU/2000/1099"⟩, ⟨79, "DU/2000/1099"⟩, ⟨82, "DU/2025/146"⟩, ⟨84, "DU/1997/939"⟩, ⟨85, "DU/2012/855"⟩, ⟨86, "DU/2004/1546"⟩, ⟨87, "DU/2004/1546"⟩, ⟨88, "DU/2004/1546"⟩, ⟨89, "DU/2011/1175"⟩, ⟨90, "DU/2011/1175"⟩, ⟨91, "DU/2011/1175"⟩, ⟨92, "DU/2011/1175"⟩, ⟨93, "DU/1997/934"⟩, ⟨94, "DU/1997/934"⟩, ⟨95, "DU/2015/1844"⟩, ⟨96, "DU/2015/1844"⟩, ⟨97, "DU/2015/1844"⟩, ⟨98, "DU/2005/1538"⟩, ⟨99, "DU/2017/819"⟩, ⟨100, "DU/2017/819"⟩, ⟨101, "DU/2011/715"⟩, ⟨102, "DU/2011/1175"⟩, ⟨103, "DU/2005/1538"⟩, ⟨104, "DU/2017/2486"⟩, ⟨105, "DU/2017/2486"⟩, ⟨106, "DU/2017/2486"⟩, ⟨107, "DU/2017/2486"⟩, ⟨110, "DU/1997/939"⟩, ⟨111, "DU/2004/1546"⟩, ⟨112, "DU/1997/934"⟩, ⟨113, "DU/2004/1546"⟩, ⟨114, "DU/2005/1539"⟩, ⟨117, "DU/2005/1539"⟩, ⟨120, "DU/1936/283"⟩, ⟨121, "DU/1982/210"⟩, ⟨122, "DU/1993/211"⟩, ⟨123, "DU/1994/83"⟩, ⟨124, "DU/1994/591"⟩, ⟨127, "DU/1996/475"⟩, ⟨128, "DU/1997/553"⟩, ⟨129, "DU/1997/934"⟩, ⟨130, "DU/1997/939"⟩, ⟨132, "DU/1997/926"⟩, ⟨133, "DU/1997/940"⟩, ⟨134, "DU/1999/930"⟩, ⟨135, "DU/2000/580"⟩, ⟨136, "DU/2001/508"⟩, ⟨137, "DU/2000/1037"⟩, ⟨138, "DU/2000/1099"⟩, ⟨140, "DU/2001/1351"⟩, ⟨141, "DU/2002/1068"⟩, ⟨142, "DU/2003/535"⟩, ⟨145, "DU/2004/1207"⟩, ⟨146, "DU/2004/1205"⟩, ⟨147, "DU/2004/1546"⟩, ⟨148, "DU/2005/551"⟩, ⟨149, "DU/2005/1538"⟩, ⟨150, "DU/2005/1537"⟩, ⟨151, "DU/2005/1539"⟩, ⟨152, "DU/2006/1119"⟩, ⟨153, "DU/2006/1077"⟩, ⟨154, "DU/2007/1206"⟩, ⟨155, "DU/2012/855"⟩, ⟨156, "DU/2010/530"⟩, ⟨157, "DU/2010/857"⟩, ⟨158, "DU/2011/715"⟩, ⟨159, "DU/2011/1175"⟩, ⟨161, "DU/2015/238"⟩, ⟨162, "DU/2015/1844"⟩, ⟨163, "DU/2016/996"⟩, ⟨164, "DU/2016/1579"⟩, ⟨165, "DU/2017/819"⟩, ⟨166, "DU/2017/2486"⟩, ⟨167, "DU/2018/723"⟩, ⟨168, "DU/2022/1488"⟩, ⟨178, "DU/2000/580"⟩, ⟨208, "DU/2018/723"⟩, ⟨211, "DU/2025/146"⟩, ⟨213, "DU/2016/996"⟩, ⟨214, "DU/2015/238"⟩, ⟨215, "DU/2018/1000"⟩, ⟨215, "DU/2019/125"⟩, ⟨217, "DU/2018/723"⟩, ⟨218, "DU/2015/1844"⟩, ⟨219, "DU/2017/2486"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨125, "DU/1995/18"⟩, ⟨126, "DU/1995/420"⟩, ⟨131, "DU/1997/883"⟩, ⟨139, "DU/2000/1216"⟩, ⟨143, "DU/2003/1151"⟩, ⟨144, "DU/2003/1154"⟩, ⟨160, "DU/2011/1377"⟩, ⟨201, "DU/2003/1154"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1130

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.138.187.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646798;
	b=r8k3OjId2MrHwFKWq4+Le81abCFzgk7Mrb9kc/g75azi+ZtbMVzD30sXDnw1o8pHIUCw
	 05uWru6aloTmHcucTClW1L2LFYG2jn265BJ5n6B02YfG7qss3AH/mTF6NvyJbO0X9NTQe
	 HevkTPA/ZsBG5hB4YYkiBVTid3V8/nysI47fEdoUNs83euNpHxruGlojL23uT+l1fTKdw
	 5QK89yKukda10OXxmbUmHSLYbKVh4xiMFCzyKX6PmRLoVpSttIoX07uENfQi0ftliK0J4
	 Y2W/tYjLFymrWLDQK0ay1r1D+yFODygMdpXAwTF+JbgT/dosMh+xzRvjkjGTdorrJ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646798;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Message-ID:
	 Date:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/98gbYf0xgWhGljhG1OzC1ObZGfMefDocOv3LwGOIsM=;
	b=X6kqAtHerKIzv2KSWUVeCUshIqve2u+Vj6HyGjeQlR6MTSKOvENvXekZux0lq9hGdYiX
	 MCZm6x5lnIb9CQ3/AjN8b5rh4kVLjnAiKK0YtUt4vfU1D6GhO1pXk+BfPMzoh4mx5gtXQ
	 rdyojQAU1m7jQVZRD0GfXstdr8wr8XCQ1NoPZ2pDvy0finOyDsOI/U5QvhQ1zQMu3Ttyv
	 xGGoze1vQjqdrJew5dVb4Pl5+oTKk5d47jUeHZcTOOXv+Zb9Xhz0pnUVGIolDQkGrw/BF
	 R280iBo4wyqF0cRGw1ws9jAYO9mbipI7R3DI/U5eyW+e/Lwk7PhU2PWQTOhMB/4ipBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=168.138.187.110
Received: from sgoci-sdnproxy-2.icoremail.net (sgoci-sdnproxy-2.icoremail.net [168.138.187.110])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DBF8D606A338;
	Sat, 19 Dec 2026 02:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBF8D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Message-ID:Date; bh=/98gbYf0xgWhGljhG1OzC1ObZGfMefDocOv3LwGOIsM=;
	b=Oz/ZVbSVoEEEgFfuQgaBIIHY+EN6FligpVgHlDUePYNyXokuGywO89FRHDTwQ0
	XFVlAnSiDMkvRFBrU8H1jQL26Hbn2Slgq3J+1zU5cMkHFmSC9Sn8o/hNiUw9q4qk
	z65141xGJtChMIkrCwmtOYzZywhprKpmdxG1KfCRSOaAo=
Received: from [127.0.0.1] (unknown [113.200.174.23])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkB2_wGv6SVriKkCAA--.11183S2;
	Sat, 19 Dec 2026 10:19:28 +0800 (CST)
From: XinCheng Wang <26031212453@stu.xidian.edu.cn>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
    "Martin K. Petersen" <mkp@kernel.org>
Cc: John Garry <john.garry@linux.dev>,
    Jason Yan <yanaijie@huawei.com>,
    linux-scsi@vger.kernel.org,
    stable@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Bin Yu <byu@xidian.edu.cn>,
    Shuo Qin <23159100078@stu.xidian.edu.cn>
Subject: [PATCH v2] scsi: libsas: Bound the host name copy in manufacturer
 information
Message-ID: <179764674802.5948.15185438668387031531@stu.xidian.edu.cn>
Date: Sat, 19 Dec 2026 10:19:08 +0800
X-CM-TRANSID:BrQMCkB2_wGv6SVriKkCAA--.11183S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Ar4rJF4rJrWrtr1ruFyDWrg_yoW8AF13pF
	Z3G3429a4UtrykCwsruw1xua45A3W8JFyjkayUCw1FvrWxXryqvryqkF40qF1Dta109Fyj
	yF4ktryDu3W5A37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9q14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4j6r
	4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIF
	xwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_Gr1l42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r
	4UJbIYCTnIWIevJa73UjIFyTuYvjfUOTmhUUUUU
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAgUMBWslSWE3uwAAsk
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

The SMP REPORT MANUFACTURER INFORMATION response copies eight bytes
from the SCSI host template name. If the name is shorter than the
vendor ID field, memcpy() can read past the end of the string, as
reported by KASAN.

Limit the copy to the smaller of the name length and the field width.
The response buffer is allocated with kzalloc(), so any unused bytes
remain zero.

Fixes: b98e66fa0b68 ("[SCSI] libsas: add host SMP processing")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: XinCheng Wang <26031212453@stu.xidian.edu.cn>
---
Changes in v2:
- Use memcpy() with min(strlen(...), SAS_EXPANDER_VENDOR_ID_LEN)
  instead of memcpy_and_pad() since resp_data is already zeroed,
  as suggested by John Garry.

v1: https://lore.kernel.org/linux-scsi/179758374445.5948.6748716032853142323@stu.xidian.edu.cn/

 drivers/scsi/libsas/sas_host_smp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/libsas/sas_host_smp.c b/drivers/scsi/libsas/sas_host_smp.c
index 2ecb8535634c1558b53772423daaec75fe6ee247..a7c3f17980e0bed546a040ecba97cf5236ef4ed9 100644
--- a/drivers/scsi/libsas/sas_host_smp.c
+++ b/drivers/scsi/libsas/sas_host_smp.c
@@ -268,7 +268,7 @@ void sas_smp_host_handler(struct bsg_job *job, struct Scsi_Host *shost)
 	case SMP_REPORT_MANUF_INFO:
 		resp_data[2] = SMP_RESP_FUNC_ACC;
 		memcpy(resp_data + 12, shost->hostt->name,
-		       SAS_EXPANDER_VENDOR_ID_LEN);
+		       min(strlen(shost->hostt->name), SAS_EXPANDER_VENDOR_ID_LEN));
 		memcpy(resp_data + 20, "libsas virt phy",
 		       SAS_EXPANDER_PRODUCT_ID_LEN);
 		reslen = 64;
-- 
2.34.1


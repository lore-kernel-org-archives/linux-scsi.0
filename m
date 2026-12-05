Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481042;
	b=ZJRRilTFAlI/BG0uI/RNYDW39CwqpGioeX5rZhgyVGRH6SECGNN228Apqy8Gu810IJl+
	 HydeU0t+DQ2HyGQAY4MXEvgDOR+jK3QAkIgrBkk4v+V4YZT2IGCd7NcRD4LHXvuax2NHO
	 s9Wd/HsVDrKAN8USlzz9R7AflJ46HKoOybSEtPTlwuvHB7ssohGNxrYOdNBc0rnfNWrBr
	 sLiYjVFDSa15zwE7wtNS0ivesMk82qQRx3pbblq3IInf9abN3fLT1fykM+8zDFs+vBHNC
	 +ffC22l0HtCc/VP7lM9G5NaNRal2aoD1kUyT5RMNUXanTkGnl5gNsgNamzCvvzPOyIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481042;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=UPdK5F9JvzHdikAPv+DDFNAz0IlhsJun93BjVBnwvds=;
	b=1jVJvNKlmdRgN06xi0UqjI8itLxaWEV+MJ03CiOcJfx6t0tLklpFJiDCq60HCnETSK6r
	 KUh8YEE9RIl/d/6KcoVd75Z4OUaGJEV7vDOXSUph1ki8e2dYCpRGlX0mu4o3ALWq9zJ0J
	 LBFJbclrYN+3pVCVQw5/TkThVu/l5O9pX1PRl5T5FIoU6tfQdl57d7h6795xSGgY0ESko
	 f5eD2ts3wgyaALnmynnhDguLe3YP2m9biG2uZ0eXPmVyJix3MUy9mP2YE/N/ba9+42fxl
	 MOsC6CqxE1Op5/teHBHmq7NnjNFoPqT+ki2TyYznmE2Gs2rxUUKXh1mg4Eh/tESZYdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 089A7606A322;
	Sat,  5 Dec 2026 14:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 089A7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=UPdK5F9Jvz
	HdikAPv+DDFNAz0IlhsJun93BjVBnwvds=; b=MpxIJmGww6sVo/s7vftTxJvJvY
	F6IgePY3nM10RtQcsN6VDYfrCADhKnWmRkWKkXwYdYSvBrDeNCK8G1LcnYlUFz3o
	VJr6a9V2Nkm2XlHYeFIbMYztOZaeinPlTMfLPPZCiDvW+KSoN4qHMMKS8KenEaKB
	KIIRKdf/FeWTuy6vs=
Received: from q.localdomain (unknown [113.200.174.40])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkA2PQDkHxRrIquTAg--.47576S2;
	Sat, 05 Dec 2026 22:30:05 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Ram Vegesna <ram.vegesna@broadcom.com>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH v2] scsi: elx: libefc: Initialize the virtual port list lock
Date: Sat,  5 Dec 2026 22:29:55 +0800
Message-Id: <20261205142955.125562-1-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:BbQMCkA2PQDkHxRrIquTAg--.47576S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uFWxGFykZrW8Jr13JF43KFg_yoW8Ww15pF
	4fJr1UCFZ8Jw4xCa1DJ34I9r4jvan2gFW2ka1j9345ury5AFWvvF1rtwsF9F10qFW7Aan5
	tFyDtF1UJ3WDAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUB0b7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64
	vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8G
	jcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2I
	x0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK
	8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I
	0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU2jXdUUUUU
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUSCWsS2c12oQADsl

The virtual port helpers protect efc->vport_list with vport_lock, but
efcport_init() initializes only the list head. The dynamically allocated
efc object therefore contains an uninitialized spinlock. Taking it during
virtual port teardown can trigger a spinlock debugging failure.

Initialize vport_lock alongside the list before any virtual port helper
can use it.

Fixes: d7b71fd2195e ("scsi: elx: libefc: Emulex FC discovery library APIs and definitions")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---

Changes in v2:
- Correct the Fixes tag to the commit introducing vport_lock and its
  initialization function. No code changes.

v1: https://lore.kernel.org/r/20261205095431.114279-1-23159100078@stu.xidian.edu.cn

 drivers/scsi/elx/libefc/efclib.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/elx/libefc/efclib.c b/drivers/scsi/elx/libefc/efclib.c
index ceec0e2a0266adb3b3474e080cf0f263a744c28d..94a0022b55ea6eea9b4a8baa7fe98bae595d62da 100644
--- a/drivers/scsi/elx/libefc/efclib.c
+++ b/drivers/scsi/elx/libefc/efclib.c
@@ -26,6 +26,7 @@ int efcport_init(struct efc *efc)
 
 	spin_lock_init(&efc->lock);
 	INIT_LIST_HEAD(&efc->vport_list);
+	spin_lock_init(&efc->vport_lock);
 	efc->hold_frames = false;
 	spin_lock_init(&efc->pend_frames_lock);
 	INIT_LIST_HEAD(&efc->pend_frames);
-- 
2.34.1


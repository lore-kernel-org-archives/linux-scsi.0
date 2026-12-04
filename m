Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349857;
	b=bkQCQTsOyY17DrH96rvGz/nW+12aQCC+2FDSaExE70foHh3B4VJAjLMkjzeZQcSsQm/X
	 uxqRuYeMViYhaYSReGNEHNLubTluogWfxsF0N4W3n7Dz3yC58jyZF4muswxMRpfZ2v8mG
	 Jwol/lPcO0biGG3846tDP/lSwGW/4UdsWag8IGaouXm7QSg/QWL1Koc5RY90+lQ+MXkhM
	 b6ZOoGPfCijFlzVsNDVz7047Ojt+UvrvONmkU6LqV/IRxAcbOLr9bP4n1ubNDNnXcHCzn
	 R4sa+CKaGVtE/gGWJ68ASyuMA5kTMJiE0cjZc1Ce7O7a5L7IM+8dIy8c7w82vkAHL3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349857;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=vjCxkPI+6I5R/CoNlxiT3jxQmwsQscgCN5LB26Wogoc=;
	b=cbbp6gGNg4W4nHEU4fDg+awxFemD4QPK8DFmVDiYNEk+0DQXGs3tz70Llh2y2cgGWT8j
	 DPkZB+tq5JA6ShZvzxI1czvllRyTW38amjMhOsw3E09XP0OQB+iUOCaUfdILY3zp5n9AU
	 AB8Md03J2zY6zMtAihj5Qc2/l4JSvKNfFSNCbFtbUo5zGzqfOCctQUfUlX0yCL4QpPWSz
	 9rN/FJT23hPnLWbBafKd/iiIg8gUJN3R7zHWvsZfLY/BWQdEh3IVJ1PXEdYiEd/zP+Z/d
	 ZNOwlmd8EvEMh6hoDOsDE6umvzRzxUsr1ri4QHcLgytCi0e8rp8Diw62gttNU+v3ChQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dolIwlrc;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCEC606A322;
	Fri,  4 Dec 2026 02:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDCEC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dolIwlrc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=vj
	CxkPI+6I5R/CoNlxiT3jxQmwsQscgCN5LB26Wogoc=; b=dolIwlrchGlDxyFOMn
	H2EWa8lx9Id0mrP+Szj/67eP4cgaBfpkXxOuqUWbUn31exCRB8eu1sJo2mt8dQU2
	ZcA4S8d1aUD+dbYZCyYZFRM06mG0+7IZGR4w/DpSv/FUp0GbOd60qv/BENl6r2EM
	NgSbXhp56lLh0L/XAobSfb/VE=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgAXzx2CHxJrmqbVJA--.57728S2;
	Fri, 04 Dec 2026 10:03:47 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Bart Van Assche <bvanassche@acm.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] scsi: core: include scsi_lib KUnit tests in modular builds
Date: Fri,  4 Dec 2026 10:03:44 +0800
Message-ID: <179634982482.74470.2785930501744791630@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:PSgvCgAXzx2CHxJrmqbVJA--.57728S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr4UWrWkKFyrAryDWry3Arb_yoW8ZF15pa
	yrKa4jyrWDXa48Ca98Cr15GFyava95Jrn0qFyfWw4UZF98XFy8Cw4DKw13ZFWDJ3Wkt3W0
	v34Yvay3JFykJFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pMg4frUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QNHEGsSH4MG7wAA31

The SCSI library tests are included from scsi_lib.c rather than built as
a separate module. Selecting the test as m therefore defines the module
form of the option, which the existing ifdef ignores.

Use IS_REACHABLE at the inclusion site. This enables the tests for a
modular SCSI host with modular tests without making built-in SCSI
reference module-only tests.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 25a1f7a0a1fe ("scsi: core: Add kunit tests for scsi_check_passthrough()")
Fixes: f7c7190f49b8 ("scsi: core: Really include kunit tests with SCSI_LIB_KUNIT_TEST")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
Geert previously proposed a separate SCSI test module. This fix keeps
the tests in scsi_lib and needs no exported SCSI helper. It does not
enable independent loading of these tests.
https://lore.kernel.org/r/48ca5e827ca420bbdbabb1643e2179dc95c9e0b7.1710849638.git.geert@linux-m68k.org

The patch was prepared with Gemini and revised with Codex assistance
(Assisted-by: gpt 5).

Built scsi_lib.o on x86-64 with GCC 11.4 and W=1, with KUNIT=m and
SCSI_LIB_KUNIT_TEST=m. With SCSI=m the suite was absent before and
present after the change. With SCSI=y it remained excluded after the
change. The suite was not executed.

 drivers/scsi/scsi_lib.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/scsi_lib.c b/drivers/scsi/scsi_lib.c
index ab39514cc0c6bd485e424f103619c692e710ca7b..948918803831907488f0ccf68b741f4b2f902f0a 100644
--- a/drivers/scsi/scsi_lib.c
+++ b/drivers/scsi/scsi_lib.c
@@ -3611,6 +3611,6 @@ void scsi_set_sense(struct scsi_cmnd *scmd, int desc, u8 key, u16 code)
 }
 EXPORT_SYMBOL_GPL(scsi_set_sense);
 
-#ifdef CONFIG_SCSI_LIB_KUNIT_TEST
+#if IS_REACHABLE(CONFIG_SCSI_LIB_KUNIT_TEST)
 #include "scsi_lib_test.c"
 #endif

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106


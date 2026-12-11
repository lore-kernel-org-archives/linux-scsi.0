Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967479;
	b=yGCbCXneUDtfUfCTX5VB/Q6OTtRd0sQKqtvCL5BFyXnJGKcbY/4vTkoq2DsHi2IUrlpF
	 t0aIa+iuMAanuiE1xIgBBvqmc4xUrbwYk/eoh21MyK0YQYZ6QcCqxxFlWbnusXhGyFj8U
	 lVt4pxy1Q6XynqvVGyYk72ndF4qrrD/RSrEnPcPvvZgpc5yq8fHVrJoa8O1M93eIuehYf
	 VpK+HEizLVNNvWh1xRI0iRz9HaxXo4mGagO7CeXrt9J1E0V43eFMx6NpNrYQgONRDfn6S
	 66s/vb/SeYYLU2hsetwjsdMwfT6G+OXVxUUcRwA+HtNfkLiklqbP03wgqH7IOa1HKqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Uyj2ict1O/MLFl7QzEJUIEm9nm2ZH6Ov2V0rxAnLVME=;
	b=w/+lPO82HhcqVGMhqnrVUZiQUrce394zTERXfi5AMsvtZRNdbKc0lgjzz4cB3Q8Ai6bv
	 O1MjSfUY5v+X+uIEmw2CnZc+GsgA7pLw2uQkK1Q8fb/ArLuQhNjoOK378MBN7THUO5LZJ
	 LrOsrMc7F8TEteUssAij8gRIqi5MgAZ8OwToqU+IIAtu5rDpgaVEDP9wGoQF6dZ+o3qvB
	 BQ6T82Y9nNrASUpzGvECiQ8PC9bdsGpjvGfec/RFKEcvj15JGYyQcr3/nF5YMZILGqOLS
	 Kmwxkwg8qbxXu3hjqa2+EdvFw4fBKt6joiRsZwcOURL49sjuFngSVeLn5Tdbx2FG9fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=REidENrA;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45EC5606A681
	for <linux-scsi@vger.kernel.org>; Fri, 11 Dec 2026 05:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45EC5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=REidENrA
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d6036854so1271559c88.1
        for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 21:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796967478; x=1797572278; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uyj2ict1O/MLFl7QzEJUIEm9nm2ZH6Ov2V0rxAnLVME=;
        b=REidENrA8PHu2+SnLG23kWd5vvIqUugJy0IdSv7jazBBFtk1K4BrVuIwxCnePrBRTY
         ILJtaEZhVsJr0JULsDvv2frCX4wOekOgwH1aGlkhnd1dbR8HnQcrIGlL0Jkmjs/sxjAC
         R40lTzZnIt/u16ygfuwbRfVHiR5p8qY2wJrOAU8BgPgMc6k3wqFrW9gdrY864KvUqiR3
         g8uwEMOWb6GncGp7trokZ3gt9G74G78d9rPNlAab7KCwRIQ/D2gPRIgGd20HS18oIzf8
         ICdKYHH2Me4xvnG4Adilkr1Wh8wRA9olRwtvro8L6lXVn8WbKIDD7OSbvqQOMLyLPO/p
         C+Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967478; x=1797572278;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uyj2ict1O/MLFl7QzEJUIEm9nm2ZH6Ov2V0rxAnLVME=;
        b=X0/ii9AacTxN5FjHw9FvlO0z5KOpHotwRWGU31vth0KmJzSeEZ4QcNjkV0PBbZP7Cq
         uYEEOKzgNZJu8T9LPxozJsp/bhjzQrJVCpYEAz7zuuUNA39fGFqxWb/xP9pS2198iIiQ
         D/QLbfJs+RSX4ixTLopI07FlVX2FtlyU2cOgx+f9+KXezEaqSYX8SGfgPpKm7oyUbUDN
         SAaSjx6MCfAqoLHv5yUuOkK5Hpbbi1xgRnFOn7Og6yeP6qiDuRJpe4FMAri64AVvPS/z
         1wGfNK3/HNMxlQ0ICSzo0NjzAzLv1ASWPFLwuUFRDY27Bff3uIpRG14YOwN/XzZwh3fd
         OOyA==
X-Gm-Message-State: APuU4Z/gHpBd19h8h0Sikq/OSZIO8tvsANhMMz0iLbX9J1ogTcqjH8uA
	LdvAIRL62MIf1Gd/Eq5YnvPfmIuiMIj8y7IyWIeOKGjLRO9+GG4kyUWLjE3Bgse5mmwMn0rgDvi
	+W2doqtr8qA==
X-Received: from dldnz14.prod.google.com ([2002:a05:701a:ca0e:b0:184:6cc9:b13c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc55:10b0:1b6:15cc:b7ef
 with SMTP id a92af1059eb24-1b615ccbe27mr990355c88.25.1796967478075; Thu, 10
 Dec 2026 21:37:58 -0800 (PST)
Date: Thu, 10 Dec 2026 21:37:31 -0800
In-Reply-To: <20261211053731.819146-1-irogers@google.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211053731.819146-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211053731.819146-3-irogers@google.com>
Subject: [PATCH v2 2/2] scsi: qla2xxx: Fix stack buffer overflow in qla2xxx_print_sfp_info()
From: Ian Rogers <irogers@google.com>
To: Nilesh Javali <njavali@marvell.com>, GR-QLogic-Storage-Upstream@marvell.com, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

In qla2xxx_print_sfp_info(), PRINT_FIELD() appends "|"-separated flag
names into a 64-byte stack buffer (u8 str[64]) using strcat() and
snprintf() while decrementing a signed leftover counter by snprintf()'s
return value and advancing ptr by the same amount.

Because snprintf() returns the length that would have been written rather
than the truncated length, two blocks exceed the 64-byte buffer when all
flags are set in SFP EEPROM data:

- The media block (a0->fc_med_cc9, 7 flags) totals 83 characters plus the
  NUL terminator (84 bytes). The sixth PRINT_FIELD() drives leftover
  negative (-8) and advances ptr past str[64], so the seventh
  PRINT_FIELD()'s strcat(ptr, "|") writes out-of-bounds on the stack (or
  panics under CONFIG_FORTIFY_SOURCE=y) and snprintf() passes a negative
  size to vsnprintf().
- The FC Link Tech block (a0->fc_ll_cc7 and a0->fc_tec_cc8, 5 flags)
  totals 76 characters plus the NUL terminator (77 bytes), truncating
  "Long Wave (LL)" to "L" and leaving leftover negative (-12) and ptr
  past str[64].

Enlarge str to char str[128] and rewrite PRINT_FIELD() to append with
scnprintf(str + pos, sizeof(str) - pos, "%s%s", pos ? "|" : "", _str),
which always returns the number of bytes actually written (strictly less
than sizeof(str) - pos), keeps str NUL-terminated, and cannot overflow
even if additional flags are added later. Undefine PRINT_FIELD after
qla2xxx_print_sfp_info().

The media block overflow was flagged by Sashiko AI review on v1; Gemini
assisted with auditing the adjacent blocks, drafting the fix and
changelog, and writing the QEMU KUnit test harness. Verified before and
after via a local KUnit harness calling qla2xxx_print_sfp_info() in QEMU
with CONFIG_KASAN=y, CONFIG_KASAN_STACK=y, CONFIG_FORTIFY_SOURCE=y, and
CONFIG_STACKPROTECTOR_STRONG=y:
- Before: setting all FC_MED_* bits hit "strcat: detected buffer
  overflow: 2 byte write of buffer size 0" and __fortify_panic() (kernel
  BUG at lib/string_helpers.c:1044) inside qla2xxx_print_sfp_info();
  setting all FC Link Tech bits truncated output to "...|Short Wave
  (SL)|L".
- After: all four KUnit cases (format strings, all media flags, all link
  length and FC link tech flags, and empty flags) pass with zero KASAN,
  FORTIFY, or WARN reports and emit the full 83-character SFP Media and
  76-character SFP FC Link Tech strings.
Build-tested with LLVM=1 W=1 and -Wformat-security; not tested on QLogic
Fibre Channel hardware.

Fixes: e4e3a2ce9556 ("scsi: qla2xxx: Add ability to autodetect SFP type")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/scsi/qla2xxx/qla_init.c | 43 ++++++++++++---------------------
 1 file changed, 15 insertions(+), 28 deletions(-)

diff --git a/drivers/scsi/qla2xxx/qla_init.c b/drivers/scsi/qla2xxx/qla_init.c
index c231b6bac95c..c516e66ae99f 100644
--- a/drivers/scsi/qla2xxx/qla_init.c
+++ b/drivers/scsi/qla2xxx/qla_init.c
@@ -4093,26 +4093,17 @@ qla2x00_alloc_outstanding_cmds(struct qla_hw_data *ha, struct req_que *req)
 	return QLA_SUCCESS;
 }
 
-#define PRINT_FIELD(_field, _flag, _str) {		\
-	if (a0->_field & _flag) {\
-		if (p) {\
-			strcat(ptr, "|");\
-			ptr++;\
-			leftover--;\
-		} \
-		len = snprintf(ptr, leftover, "%s", _str);	\
-		p = 1;\
-		leftover -= len;\
-		ptr += len; \
-	} \
-}
+#define PRINT_FIELD(_field, _flag, _str) do {			\
+	if (a0->_field & (_flag))				\
+		pos += scnprintf(str + pos, sizeof(str) - pos,	\
+				 "%s%s", pos ? "|" : "", _str);	\
+} while (0)
 
 static void qla2xxx_print_sfp_info(struct scsi_qla_host *vha)
 {
-#define STR_LEN 64
 	struct sff_8247_a0 *a0 = (struct sff_8247_a0 *)vha->hw->sfp_data;
-	u8 str[STR_LEN], *ptr, p;
-	int leftover, len;
+	char str[128];
+	size_t pos;
 
 	ql_dbg(ql_dbg_init, vha, 0x015a,
 	    "SFP: %.*s -> %.*s ->%s%s%s%s%s%s%s\n",
@@ -4139,10 +4130,8 @@ static void qla2xxx_print_sfp_info(struct scsi_qla_host *vha)
 	    (int)sizeof(a0->vendor_pn), a0->vendor_pn);
 
 	/* media */
-	memset(str, 0, STR_LEN);
-	ptr = str;
-	leftover = STR_LEN;
-	p = len = 0;
+	str[0] = '\0';
+	pos = 0;
 	PRINT_FIELD(fc_med_cc9, FC_MED_TW, "Twin AX");
 	PRINT_FIELD(fc_med_cc9, FC_MED_TP, "Twisted Pair");
 	PRINT_FIELD(fc_med_cc9, FC_MED_MI, "Min Coax");
@@ -4154,10 +4143,8 @@ static void qla2xxx_print_sfp_info(struct scsi_qla_host *vha)
 	    "SFP Media: %s\n", str);
 
 	/* link length */
-	memset(str, 0, STR_LEN);
-	ptr = str;
-	leftover = STR_LEN;
-	p = len = 0;
+	str[0] = '\0';
+	pos = 0;
 	PRINT_FIELD(fc_ll_cc7, FC_LL_VL, "Very Long");
 	PRINT_FIELD(fc_ll_cc7, FC_LL_S, "Short");
 	PRINT_FIELD(fc_ll_cc7, FC_LL_I, "Intermediate");
@@ -4166,10 +4153,8 @@ static void qla2xxx_print_sfp_info(struct scsi_qla_host *vha)
 	ql_dbg(ql_dbg_init, vha, 0x0196,
 	    "SFP Link Length: %s\n", str);
 
-	memset(str, 0, STR_LEN);
-	ptr = str;
-	leftover = STR_LEN;
-	p = len = 0;
+	str[0] = '\0';
+	pos = 0;
 	PRINT_FIELD(fc_ll_cc7, FC_LL_SA, "Short Wave (SA)");
 	PRINT_FIELD(fc_ll_cc7, FC_LL_LC, "Long Wave(LC)");
 	PRINT_FIELD(fc_tec_cc8, FC_TEC_SN, "Short Wave (SN)");
@@ -4198,6 +4183,8 @@ static void qla2xxx_print_sfp_info(struct scsi_qla_host *vha)
 		    "SFP Distant (OM3): %d m\n", a0->length_om3_10m * 10);
 }
 
+#undef PRINT_FIELD
+
 
 /**
  * qla24xx_detect_sfp()
-- 
2.56.1.987.g2ec0ab4260-goog


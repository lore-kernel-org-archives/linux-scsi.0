Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923257;
	b=zzfUFrAtDbhbi2ZyxdfAUWJINUlXGSesBwf/l2txDj5NiCx22KkV8p61aGqdjhaerb20
	 4VmE2Uj6c+o3+Js7fuk5CI/Lgo57sYmALp9nFH92chNh8Dwm8+sB+72sHXB6tEMTNuO3C
	 foxPbbWu5eI8FDyr7YB2KKw/XPfd2yOfKqwo8icAs5mXH0Z4cnXpQJ8DhksMufcVm2wfa
	 kLhboB2au+nfzRP27tequQRM8hpJfUgMgiII4eJ3OCwG8DACUm4Q8EIgRhe3UjEv9UHt5
	 BWWJX3Tfoxl4VQjFW+jhV3NbkPtFFWNKkkC5KCL+10UpHjuAvDkcOBCTNE05D2aarfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6lb8ijaEUgbPRpkR5iv/nuj9djc5WvwAO4mWlCFozQw=;
	b=L2GyAZnd35Fzv1XCkzJPexuHENSGXsqmQ6Rqg9B/1s9p/YQkHN3+Oa2uRk2L2s8Dwc/O
	 ZDXs2jw8Q/y0J2hgvy0IusZ5l7qNEIqhSVplCIzPwmFFmU549e/WOozxAj4wrECj60rGn
	 +Gl1cYGB/VMIWBV6gsaGKzTWUgcYAhgxdaNaulQfrH3Y36hqF49EBimrk9/kfmALrQ2hj
	 q0a7tWojqBOJPMgYB9K7Uq2VAdY4gMw1eDgtKoUPXM2waEDkqbx0dpDdD01q/88aQ3I32
	 cV8aG0dgZdxzls7DNsLz2z8n3yLp/y5Io0KqY9s60QE+ar59puFKYJsZ5FPl/P5gTGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rl9Dot6/";
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 377D7606A33B
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 07:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 377D7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rl9Dot6/
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so355224b3a.1
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 23:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797923256; x=1798528056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6lb8ijaEUgbPRpkR5iv/nuj9djc5WvwAO4mWlCFozQw=;
        b=rl9Dot6/QYbkF4pyiPHQDCg2f3qUrCMn4YYtDwKBmXO22Gx2YFR/VsKdvA/lXt5ncg
         UdAMk/JgB/pgp3AWYsd8oslmlwNLFGyr/6V3xGEgycZA7LO/5nHPc0yDhpbGcp0yONGM
         /delG+a5T+X10BNuv/Vv8kIAbiJWf9VB46lCFYBPj4WiMKWjNVaX2JJ6957nXwKZWuXS
         bb9EqRRHoEAlFbcAJzcb/esxjlSLhtCTKDI6CWa2kcmQv/TXsEmlcTaRp1cBGJRGj0qS
         IlmzZLnnwutSBZJ1izhwfEFM04vjWv+riSITi1yFZ12pUDdaSTz2/jlRjOig/C2KB/Xx
         3hJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923256; x=1798528056;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6lb8ijaEUgbPRpkR5iv/nuj9djc5WvwAO4mWlCFozQw=;
        b=S/zlaV6zd8cKwmuHji+ZkOuCqrCOZKkeZfiZy7t0LRRhMCS6D5vWpYb8amu3ySlO98
         JTIBDT3DEPWNhoA/tVngC1TL0Z/gVySVWo0xPaMxbmV5221qsySXV6AmeINB435nM5eo
         0koWrgT/PSRqMf1RK8SFzWheC4gaKB9lVcgA8eJMc/EEdoPEqbPFwi0bV2foJSXTRtNW
         Rfu6rBdvq2q+zOM4rDJUhcXPaRI4siCyaT1yFVNuZclbZ6XB6HJCiJDGjjMYmyLK6Jpj
         hbFHKPOnpDoOuNLMtjvk3BkKlF+LWi9yG3a9v84c31N3TDWpg6X6ysG0Hg8i71cVDsrJ
         TKxQ==
X-Forwarded-Encrypted: i=1; AL+hErFmvBCD4HClf5kaiNOrZFxZzVXUKmq6tej8w7QIrmAKOr1HCbFOrV47LMXq9qcS976jCUZKK8Hrkxza@vger.kernel.org
X-Gm-Message-State: AB4q+uGUUN8WR4MCEl8SZsld6Q3tkkGFCAgs3Ez+2tReGLnFnX6203aI
	s7fNmG6OCDiftFm6CJKC1vN+Fb8vIxZJpvZMAuQJsMqwJjuVeEMlzJ2j
X-Gm-Gg: AZFdTZfo6axTfSgSgwj0BS0owoZzW7QjSkBt5GZnsvap3CzGal01hdIaKGnthD964ue
	AlRCheCpfb0gOCUnGukh0QmZEJzuq8bPLz8kft1AP89niB1/P2U9gA8tjXrUnHSnzJiwnz5QW7b
	sjfZQyii/ciZO81bnMQS8B1svLduaJZhqGzCOuqK9DJRzGLwgPszZ0xqqkJTWcJGkwSqVwQ+4EY
	zpKHoZdNlBRTuV3WgLWZqJMFEcu8bcTyTYgfKDeLI2vt9GmzZ0h5A5lWfeK8K8H3qYHt25XcU0a
	XO0IS/D6qqUdwJS87OlaA3lfBswoKJbHmT5j2n6KMYVEM8k/e/iiSTrI2J67VcUWW5iCXSMlVe4
	qpOVdtMLcvZLADMK92vkhAkuCn6diEvRBYI2Znch3pG87dTcaAjWuWHBRcqrFRAMNOY/dshFimv
	w6WjBcopzfLw5q0kW1eQwynz3Z0uiQ4s//tTFvWdiiX3Bp0MWWhoQqYW8aj/ajS1kY2mgz/ZAuf
	xQych12w1RDf/uTYNDucQRkYYhwvkczL/CY18ztoR0wmzBrG56y/a8E6CejXRS21glFpeP9dVfo
	2julthY1jwuCd6bHenbpmvD5A5KTWJtmWu4Yn+sssYjqqzhdQLyiwwVhfQvU484YeM8MgJb8MD0
	+mZQXlbfvWfNu/Qzgm5M=
X-Received: by 2002:a05:6a00:92a7:b0:8e9:cfd7:adb6 with SMTP id d2e1a72fcca58-8f274e39953mr1045675b3a.54.1797923256458;
        Mon, 21 Dec 2026 23:07:36 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529bbsm7482483b3a.23.2026.12.21.23.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:07:36 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] scsi: target: core: Reject malformed ISIDs in iSCSI TransportIDs
Date: Tue, 22 Dec 2026 04:06:42 -0300
Message-ID: <709c8c0b-cb8e-4a42-8246-2d1f8a9681a1@gmail.com>
In-Reply-To: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iscsi_parse_pr_out_transport_id() accepts a format 01b iSCSI TransportID
as long as at least eight bytes and a NUL follow the ",i,0x" separator.
It does not look at the ISID itself, so an empty ISID (a NUL right after
the separator) or one that is not twelve hex digits is accepted. The
registration that SPEC_I_PT or REGISTER AND MOVE then creates has
isid_present_at_reg set and a binary ISID that target_isid_to_bin() makes
up from the text: zero for an empty ISID, and for other malformed text a
value that no iSCSI session reports.

The field carries the hexadecimal digits converted from the binary iSCSI
initiator session identifier (T10 03-203r2, the TransportID update for
SPC-3), and the ISID is six bytes (RFC 7143, section 11.12.5). Twelve
digits is the form that preserves all six bytes, the one in which
lio_sess_get_initiator_sid() reports the ISID of a session and
iscsi_get_pr_transport_id() returns it in READ FULL STATUS, and since
commit fb8fd1da808f ("scsi: target: core: Compare all six ISID bytes
when identifying a nexus") the only form that can match a session.
Reject any other ISID, so that the command fails with INVALID FIELD IN
PARAMETER LIST as for the other malformed TransportIDs. Registrations
restored from APTPL metadata do not go through this parser and are not
affected.

Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_fabric_lib.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/target/target_core_fabric_lib.c b/drivers/target/target_core_fabric_lib.c
index ccfeba6451..150832cb7a 100644
--- a/drivers/target/target_core_fabric_lib.c
+++ b/drivers/target/target_core_fabric_lib.c
@@ -299,6 +299,7 @@ static bool iscsi_parse_pr_out_transport_id(
 	u32 tid_len;
 	int i;
 	u8 format_code;
+	u8 isid[6];
 
 	/*
 	 * The 4-byte iSCSI TransportID header (FORMAT CODE + 2-byte ADDITIONAL
@@ -373,13 +374,17 @@ static bool iscsi_parse_pr_out_transport_id(
 		}
 		/*
 		 * The registration code reads the ISID as a C string, so
-		 * require a NUL inside the rest of the descriptor.  Keep the
-		 * existing minimum of 8 bytes after the separator: a valid
-		 * ISID is twelve hex digits, and target_isid_to_bin() falls
-		 * back to the first eight characters of anything else.
+		 * require a NUL inside the rest of the descriptor.  The ISID
+		 * is six bytes (RFC 7143) carried as the twelve hex digits of
+		 * its value.  Reject anything else, an empty ISID included:
+		 * it would be registered with isid_present_at_reg set and a
+		 * binary ISID that target_isid_to_bin() makes up from the
+		 * text (zero for an empty one).
 		 */
-		if (buf + tid_len - p < 8 || !memchr(p, '\0', buf + tid_len - p)) {
-			pr_err("Incomplete or unterminated ISID in iSCSI Initiator port TransportID\n");
+		if (!memchr(p, '\0', buf + tid_len - p) ||
+		    strlen(p) != 2 * sizeof(isid) ||
+		    hex2bin(isid, p, sizeof(isid))) {
+			pr_err("Malformed ISID in iSCSI Initiator port TransportID\n");
 			return false;
 		}
 		*port_nexus_ptr = p;
-- 
2.55.0


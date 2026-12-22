Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983192;
	b=WtszoOgUlqde+xffXr0IYZ0RCeM+cRQfT1Fm4ekZew5nOTOZhrTkiiwHuqsiBzJVvYjp
	 vT2rfbIHv0AKwKksqvoHO2TcZIyEo73IeROoqGt04tB53PIwcSCebfjsnUZ/bjnJx3Nsi
	 ZhFlfYpKca7rVMkf9UGnuH0K+yxU8RmwGLqFWK4yzZBxWt4WBR3c74IA3sa9WH5ZRZKEn
	 /+wrrW2dPE9Hy1oEY/+qP29u/UPrDVRuqRdZd0cXe7H5XI4RW7y2AqZCSVO6QLH0QEu8X
	 Wax5Q7k7s8N/aI9E5faLbyQmhhBttyOFe3l917w0+f0pZdVbd5jHeHjmew9B4WkDz/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=14c4u3voQ6tY9az8xA0ILjAPhEgiLS7KCDUOPJEDs/0=;
	b=mdE6AqpqB7wcnZR29R/yqOiBJaiqoiYyTfVWjjrwtiSgDgzCgtp8ebbJe2vwphMCJ/mY
	 P8wU0sOSYhuC8Xg9YYa3rg67cRzlCYBiKCYX6/w22hEv1KMvA0hFOyNo2DlAZSRHhVVT4
	 mkVjsklhMhq27nTMouZ/6BQKsfBSyljGblH6JoFwRvwvcC+cmSqCguZ4LPpI7MOZ9byLG
	 wV7FVjoqxU3nLUSXq/ANr3oWxtxWBSy55lcnW00JrrkE19D4dkzT64fa46+sK848s/Ee3
	 egNTKph1pQ2IYh1yaxBtU9jXpfQ9A//OGh3TrhXY9e1WN7zHd+VGr9vufBzKi3GG3QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pdKjO//K";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE64E606A680
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 23:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE64E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pdKjO//K
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3869f03af6aso1499447eec.1
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 15:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983191; x=1798587991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=14c4u3voQ6tY9az8xA0ILjAPhEgiLS7KCDUOPJEDs/0=;
        b=pdKjO//KNbJaXsT48Qt91H+b91kEwMt8LT4qYDrdE07wKNmhMvZqeMZvPp1gHDMLQ5
         XHYTBdp76nNcVX1DTjjwZfpiEBwvduepiofOC6wxkIxLmDsZQvEFma5pfZBrh/Jaj1HD
         qLhDUGZfQuS0fK86JMJQnUez0VvF52GIKJbKPwpXzWjRACLT2a90MIiugLbmuina8p1k
         fnkcX9ILMOP5wa/YZ44gg+ie0NSc1ydhNpgI1i1gh2NqtNpDYgJTi+d2vDKs0ZrGa5g3
         IGY8dTSbA9x1H8BQSiXH9FISflDbswh91LFUM1IJsfHaiKNU0W5I+xN3pcUDb2NJ6hVd
         1IXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983191; x=1798587991;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=14c4u3voQ6tY9az8xA0ILjAPhEgiLS7KCDUOPJEDs/0=;
        b=KxciQ3Sc1bIjx65CqCGr5IrBwxAiDWSD90ZwCqq3CMiNvh8Hx1Ea4rpJKofh1KCHl+
         2oe/J3RN8/OneIASfYJRCyQTXgrDOhky0J/JU+CkLW7hZahDj1oDZ5RP0abcHS1yWvwj
         W8RAb9rErjKkuYCrq8yl5e2zgEjSkTOauZX6Pjes0F3HYiW6vR8SLlOoiRa2Xm4zkl0G
         PZmqPvZ5etko3BQCkijhYcgiFr2uV0Dr6jRtKar618/r+rLylKnD2y2fEY4SQVwh39KK
         JN0Rm/pXjIBl6tydzqwKP2gJOu4i555sZAyjciE67NNb62BzFr2+O8WjuQG15RjJBU8Z
         7ykQ==
X-Forwarded-Encrypted: i=1; AL+hErF047O/u3qWofznbPFaPjmRI1l9FRpXiCYnqUUzw0hsSLAoWCv2FxyNe400+vC35aYLTlp2/AIKMVS+@vger.kernel.org
X-Gm-Message-State: AB4q+uEI/bzS9xLYxdJvnUCvPoxAs9r39W95/r4rZL6vgLIq3ACqscUH
	Qnv9Nlx8TOeUkx1MTk21s9ffznZExfQuY5E5706f/LRYOnp18BP9idKCv3RFXIbmo9SrIg==
X-Gm-Gg: AZFdTZcqVxFRJNya/Z+kJYtAl+k9bLXSm3Q9U7Tkeu6YtRr0JjcxOgr0das5/qBfc5H
	tjAQGMaP7+avwQJUNDdguN/80u3tenoNVpLQftIqIDkQEB3k8VPmSuaDVJqH3KCR68a4YHZkQe3
	G3sxngABWqiRFS6H1gIDsNkwnJhB4bbKjI2wEUB+4aqclo+4+kjSE64Z2QpHjF2lpjbzEmOFjGk
	3sJ2v/ik8uzitKHfXgo/3FT5IwzF1xyEqz14qmpKmbw3T1FmDa5iKauOJe50c+i0jLImk24dnyD
	fbON5CbJ+IwUfeviRZHNVyfZUsJoV0L2gOWKHh/spF4UhaW6JV7PME7XswtR1HQZgOcc/Niyia1
	UVvZCztnA9QNQTmRM9eV1T3cXQKf5oL7vl4pH7iVbzbmhOi/yKwOrwBM4/X7o8pnyxWJUTzcJkq
	tQy5H/8G28GQ+ZYDs2IUBtVbtMonNDqPtxKJFbjQDieFoXf+0NM/rDALQ6fF+r3Luwnfe38KlkU
	QqEAyZsH7+LTMj8ns5s2efRhZP5C7SZjOIWEPn+hE4tRIEG+rN1noKM1IIbj8xAcOn1epkJy9re
	28blPRCjAlOIDMFGt9Rzbce3mu7pTl7jt/VGeghFbpqtfoZ3ekFDbmmfKUZUQ4ZA850x5BnuoiC
	1Or90qTKpPMQX9W22+A==
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id 5a478bee46e88-38b278ae65fmr5400313eec.3.1797983190765;
        Tue, 22 Dec 2026 15:46:30 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm37179459eec.18.2026.12.22.15.46.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:30 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 3/4] scsi: target: core: Allow VERIFY and START STOP UNIT from non-holders
Date: Tue, 22 Dec 2026 20:44:23 -0300
Message-ID: <65e24827-0578-40e6-91ac-e9b57459cbb6@gmail.com>
In-Reply-To: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com> <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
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

core_scsi3_pr_seq_non_holder() leaves VERIFY and START STOP UNIT to its
data direction fallback, which lets Write Exclusive non-holders issue
only DMA_FROM_DEVICE commands. Both are normally sent without data, so a
registered non-holder gets RESERVATION CONFLICT for them under Write
Exclusive, and now that the fallback treats unregistered non-holders the
same way, so does an unregistered one.

The table of SBC commands allowed in the presence of reservations
(T10/98-164r1, Table 3) allows VERIFY under Write Exclusive like READ,
and START STOP UNIT with START=1 and POWER CONDITION 0h under every
reservation type. Linux sd, for instance, sends the latter when it spins
up a disk. Commit 1ecc75869226 ("target: Allow Write Exclusive
non-reservation holders to READ") let registrants read under Write
Exclusive, but by data direction, which does not cover these.

List the commands explicitly, for the backends that use the SBC
emulation: it completes VERIFY without reading the medium and accepts
START STOP UNIT only with START=1, IMMED=1 and no load or eject. A
passthrough backend (TCMU) may use the opcodes for something else, such
as LOAD UNLOAD on a tape drive, so its commands keep going through the
fallback. Other no-data commands stay refused: the same table lets
non-holders issue SYNCHRONIZE CACHE and SEEK only under the Registrants
Only types.

Reproduced on an iSCSI fileio LUN, initiator A holding a Write Exclusive
reservation: VERIFY(10) and START STOP UNIT (START=1, IMMED=1) from
initiator B return RESERVATION CONFLICT whether B is registered or not.
With this patch they return GOOD in both cases, and START STOP UNIT with
START=0 still conflicts.

Fixes: 1ecc75869226 ("target: Allow Write Exclusive non-reservation holders to READ")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 479d075d42..7d024a49ee 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -470,6 +470,25 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 	case TEST_UNIT_READY:
 		ret = (legacy) ? 1 : 0; /* Conflict for legacy */
 		break;
+	case START_STOP:
+	case VERIFY:
+	case VERIFY_16:
+		/*
+		 * Decide these only for the SBC emulation, which completes
+		 * VERIFY without touching the medium and START STOP UNIT only
+		 * with START=1 and POWER CONDITION 0h.  A passthrough backend
+		 * may give the opcodes another meaning (LOAD UNLOAD on a tape
+		 * drive), so leave them to the checks below there.
+		 */
+		if (cmd->se_dev->transport_flags & TRANSPORT_FLAG_PASSTHROUGH) {
+			other_cdb = 1;
+			break;
+		}
+		if (cdb[0] == START_STOP)
+			ret = ((cdb[4] & 0xf1) == 0x01) ? 0 : 1;
+		else
+			ret = (we) ? 0 : 1; /* Allowed Write Exclusive */
+		break;
 	case MAINTENANCE_IN:
 		switch (cdb[1] & 0x1f) {
 		case MI_MANAGEMENT_PROTOCOL_IN:
-- 
2.55.0


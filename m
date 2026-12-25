Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235809;
	b=MEGiXEkOHtCuCjEr7lGohhbQKZrg5YLoTSL2m7fBLqo5anjiOgHVHI1pjUZD+VJCUaq6
	 gzaAV5qsS6WECNL84yt6DNfeyrSSd0u0BSXS4An/pBA4O2eBs4r5rfdWusvhJQLF30zHQ
	 XYqmgvzw1I82aKNEuuDxZSY3Z6uh1MeveGmNPBUlHc0R+ec8vYSp6YloRkwX27m1vHQ8L
	 PrIr6gZylhSHmfkNd9kTW7p3vvEUIJa+suasMdgLPywZ0xgeqbSEF5pR6/zwfreAC0uqD
	 zNGEkb7ImVcZ/rYiJodJ6DDaJdLi8dndT/6G6yrpe2B7ZwF4igmnQ7kWaxF/Y0/ijwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=m07jeUKUS+WBWrpAKVVy9iRYDy48ifQhCwELq8Aplwk=;
	b=1gKKbz2i/TYAtDhqtv4s/aSthgIlDWf9Ceo9mSalG+wb3yO23SiWe0aZyDn39Ydhi/Tm
	 ZNZD0iwmfHoTHQFsnsLT3iRogSwnqOJfiB1Me1OqPcuG1yQ0C8oVnymDnccGhm+UL7CmW
	 XXHVWAdflDLndIQsiEfw2j+NARivpTvoeyVczEeIeAs3mbrHZArUuBttxgHekQqKSvIHj
	 8FMS2PKQbTlsvXcB2qUVz2RYPJWStd64OLPPZw8jpwvPs4fDAMU29HPhJ4405/uanHnx9
	 7IcFS/Xc5IF2A/K6JNLSI7ue07QtX0hTzTPPAHW3hO/mVVlldRNsjeK3ZyJv4fUfCMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3EJ9j4l;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8743606A333
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 21:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8743606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3EJ9j4l
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7237344eec.0
        for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 13:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235808; x=1798840608; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m07jeUKUS+WBWrpAKVVy9iRYDy48ifQhCwELq8Aplwk=;
        b=o3EJ9j4lq+5tRQfib/Ad6G6ORNdd3lW+C0r9KKTupzCHxp3Ggqwt1BL/uRmjx8Vl8Y
         MmeuXs6/C6U43gmvBWtGDswu1x/We7pK7IUT94EdBtc91kA4PSESnXgHEM+fNNDEniZd
         0niS3mJ2o0qNdfviT+n2QKTo2R0TpiPrIF/tT1GM8UrpaCg3SCsqUUB5VJQhphQsYDnU
         n24OJ6lYsooU65znCfNJLir8efD3/5bLUdCvT2M9aqtKPG5uW5WQAHicB2G7qxImhlPI
         66d+/+G36PA6po2fSas4/ghMrW311So8GC8nVR8ly+7omdwEKPEe1njVDZVWn3nOqNMC
         Doqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235808; x=1798840608;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m07jeUKUS+WBWrpAKVVy9iRYDy48ifQhCwELq8Aplwk=;
        b=OL/ccKQthSR31WWHM4CO0QGGMP0FgI9wwtpEafOlbthJAywzUEB+6qMBfUB6rmchoM
         e8sj41XAVJ1gswgXkxnDIUyfcr+y8XQI3jrYLvzLN4p03eI4L7zgw4RWs+PzqwDAx+ZY
         iORJFdnmcW2Z3si1doV0VV8tdvAxInj0qkz8eLn5MNUMq/2uUDzZJFg83w/Fs7A8B0Wa
         nW6Z+fFBpLKz4+/JIO/mzI7ySPhogVspxauraYLlbmukPmPiO5ybvUGVWqc0OZBendnn
         zPLxA+EoNleRiOBCQ3mGE3Fn1UwZ3wSozjAiZO09ee4I4CwQGHauyzDpOAXwDL6Ey3aq
         OIfw==
X-Forwarded-Encrypted: i=1; AL+hErECfNjCsSVlJhzahMFCiWeo3ILuTkBLMQL77tSONFyrNI5MW9xo+7yR153CypTjA0bZj4ydGZGHNGGH@vger.kernel.org
X-Gm-Message-State: AB4q+uE7zFgE9XUE9Yv5j1YxBKkFnzVvBzr/HsevnNY0ES8c1xy2M9+2
	VxecAn/lXizKTLSChCGqR8MyC+ludxBCd6cQOdoixOFoeNednXGlWaxz
X-Gm-Gg: AZFdTZdl9MtbAeMgHH5IkO+qB77E0yqxpmTBlBBBTJ8b6bUMeE54ufmz20oQmMSlXrl
	p7T9PjcBcn2yiYu4/C/2A0aMGtCrPgxJalisjLKa77mr6Ww/BA1kZ1T7OzibExYXPhFC6zKvEgP
	nzdDtyEcEaE/83kZA6AnzPulDJdHwly1qmxv1tuxsy/D+Rxy2k2h8cDfEGVlc7EomgtNln/bwA1
	pruUwJf51oR7XO9L42gkSqbnFxUbQThNIVuPdjXgUwWXmsbdgQLi/uVYOeRGylbljAU7vsEm5IS
	DAwUvAaksxsidsQ+sT2FzhL+xM8zoGZq+02wpZ72wId+b0wjpuXuYDO7ZvKlJbHYEFxm2V0XAw/
	weOqW7LEfVDMVjBN9LwuKGy9dNnpZ2JA932bVFdnUTr33YdB5ywAnsbl2eSxe3ab71Bf/lguxvI
	H7c85EkSMFvZmM4A31Et1PZDEcvdEYW5i2pHEd4wDwuapAmAyaAGRL7KmrzHiq+mMtOpzGLJKl/
	JionVxa/pgWN0pZARPBdnO2m3fR43PaErVBco9m5teRa51Xpr0KwOmU6ojjE4gP8DCdIOlxKTR9
	x2LIovV11fCObHQw68+Q9m2SLVYGF2vR0/LE62mYwlwIbl3nkjCcPm4b2DLPXCC5NTdBUFfJ4Y6
	hrBY+ACrTJ6ZlEY8Q
X-Received: by 2002:a05:693c:a8cb:10b0:38d:2baa:fd58 with SMTP id 5a478bee46e88-38d2baaff7emr3610588eec.26.1798235807885;
        Fri, 25 Dec 2026 13:56:47 -0800 (PST)
Received: from nb-x1-03 ([181.94.226.15])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm31670989eec.1.2026.12.25.13.56.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:56:47 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v3 3/4] scsi: target: core: Allow VERIFY and START STOP UNIT from non-holders
Date: Fri, 25 Dec 2026 18:55:38 -0300
Message-ID: <c03d8043-c7b0-4001-be1b-d5540628c567@gmail.com>
In-Reply-To: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
References: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com> <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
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
index 0d8452a2f8..27885d0a2b 100644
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


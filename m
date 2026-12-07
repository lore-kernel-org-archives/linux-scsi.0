Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662084;
	b=3LTxOC9a56QbLhiRhlaI1DljhtmZ13bL71vwQUnnVgIr9KaLtfQaAFOMZ6anbtQoTnfn
	 0xV8Xb/7aRpo1TM2VDr3z/SYtXmuud56fcDukuCv/poySgODMhWfn2aBXdjq7eWJHEmmZ
	 mdSF6zQjejs/2leIZI5+LfYzBndh9EItaIvGa47dv0rcrBuM4wTgz8uB9tVKxmKeg6dx6
	 PHegJDobp3ij4aB6br++x5p96v9Ghs4jmvfQNBHCKEI5Nl1KlUCZttxbCOwPg7/JEAM3y
	 yy4HR56ga9z43ybnnzc/ey6uEtixSgItMLp5+WiVddxqnDekaoBssBup8T1/DIthuVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:In-Reply-To:References:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DyI2I/mIHUqi+cHREXZMrXtHZvBA78WvySPd4Jkm6rk=;
	b=lf05dT1g627upBrYXeft+b8I5jNAdI6DdhI7YsEVvIeH1WD0hhz2vR5UFg5eR7ufAJVn
	 obAca2pl4nGl1A5gpOzT8Gspiypzc9jy+KCO6YMIJfJTKLNBKCqvsk2Y9LRdmemkJT41n
	 NOhbcENDPXjXiDgW9uGY7ehWyuKpx7NZAt4SAmcnkwwHKsYId9rQiqpLht+nzgsf2hBEu
	 upvfRm8X1GmMsTrJ2hQ0P6aQbtkT1YEqlpxHgnPHduTPzMIYX0vBd93DhcrV6+cpW6Wei
	 ht7y4uvXMmdxwy1GUnoo4OYjQVVyXJPpPynXA6JavbMAmd2K1L6RS8CktYc/gvTZ2Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWxur1IR;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7008F606A31D
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 16:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7008F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWxur1IR
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f020d0169eso17535555ad.0
        for <linux-scsi@vger.kernel.org>; Mon, 07 Dec 2026 08:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662084; x=1797266884; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DyI2I/mIHUqi+cHREXZMrXtHZvBA78WvySPd4Jkm6rk=;
        b=jWxur1IRydf2+Oeg4jYQnRV6Ihq1dDrqO4J6Pf9aVzfCZrz3QQzd76fqN1S8RCVb1f
         j0lQwnmZeolmrwqfubdquYI5ncjUz4NS/8OO9/MW6dPwpTPBjMvx6z/6iQq3a0zm30CB
         TvKMxOggyToj0Kf38/JXjBPxyorQGog6HHe6YNnE8jDNlUVOoRn+XJfoJGFtHUZ6Ds6J
         kuWm1nRNizHYnATueoJozfjkMDBUjDKsXUqw6Et+ErgphRXmRsHyCSrZtaHOKj6ae+Jm
         QXf4xwUJr2fmosYY9EUKTrLidTY7RXi96M41BIaoBHtJiN0FzFUA3WMVd1FzrNDIpGJT
         Gw+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662084; x=1797266884;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DyI2I/mIHUqi+cHREXZMrXtHZvBA78WvySPd4Jkm6rk=;
        b=Hr8W7m/+nIh1tpHi8rZztZmO2YfhazuPv05vBdpbPSV5g/G6+ORVsyppcuoi9Zi06R
         SxXVX+ggt7L/XyeyBHqMerQaXF86mBsjzi1LU6eyERNgbWs560FI62f2KxJm2pN7xDLZ
         j7KMLd27h8M4/SwIpC3aJzGR52rALsYnHYizwamyaQ5VfbwBIkfFGHDJNnH1GOE8EFTl
         o1Tf4lsSUnb1BLxKLchFhp17EqLB2Nxuj1bm4/uesvVuXUfpz8SGwlfGkGruayi/8zNe
         lPYAlp4vM4ED7ulfhh8+YYUJDJTgVOGYmIUm94cMMN3DNaiFMiUXHC2GKK7zOoyt2R8l
         mkfg==
X-Forwarded-Encrypted: i=1; AL+hErHcE0hzssv+CluYrFqn0DqIrhUFPiLZnlHbe6OtlRssn1MS4udTiTv511wx6QPptVFn2TARooriRm3B@vger.kernel.org
X-Gm-Message-State: AB4q+uFaW8F99OcLWgiayRhbcawxMkVGMkoD4Kp12wFv8/Gu44+s+Hs7
	PO/SLh5sHLpkM2erkXrO5hO8KVSf61to4ntI3jU+MgOcrs7jhYv8x/u6
X-Gm-Gg: AZFdTZdGvRGsQHaRu3CcEC1u3e2LLNMyrarorktRDvmP8qxF4KWc0fZeI3c/ggRsjhT
	CmFMmYkM2Px9tEyRzpNSMclhTh7sIDvmUCiox/MFjkdVRUnoARhx8be63w1rcGEwfQU6imL2iIf
	DzxLSfo4EBiBJAgo7mibl58kvBKEovXWdq7Iko5u4xzJGlNkz57OY3rycw4dYwpB+kGboqZKg+o
	igwhIef8i0S2XkqTCiFwFBOzBIFDGTsUSEP4E8amSHP98rJy+dtkoK8kgxTdmLssMaF+t/tfnt4
	fpkFp3VA6V7JbRt4gX5U2HfJB+iM4Rn89aWEXN+fa7o01zfOFSu4iinzRvnCit4+sJIuAOgO0tL
	U65CMpIFVAfZJmMOP/zutrZY0fYKLJv833seAf5MjRwzpAi+eJtzctN38VaR25NqBAwNFZFBYvZ
	syHAKBXxUryZuC3G0q/LSsQVC7uzxkAKi6FBQbw3Damfmy0bU1sjbcHOlILaMj/B9V2EF+L0u3k
	Q3hFLGBBnsXHoqQ1exOOJkA/9Z819hDZu3spTc3EnF6xUIeikXv2qfrBw1oup0sXyVJgiCI8FZQ
	VkhEjmCeY8e8GvZrbVnMlpAAQe0ut8Rv7xiQgXAGKQB4FUAYC6wwGs2KJhpjBsVOrcLVUQoLlg=
	=
X-Received: by 2002:a17:90b:3990:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b5e0687e3cmr9593076a91.63.1796662083626;
        Mon, 07 Dec 2026 08:48:03 -0800 (PST)
Received: from nb-x1-03 ([181.120.144.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7fd9sm42298a91.12.2026.12.07.08.48.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:48:03 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Ram Vegesna <ram.vegesna@broadcom.com>, "Martin K. Petersen" <mkp@kernel.org>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <0de2a8a5-7f1d-4b9c-b3d8-5fc1c8c05f4c@gmail.com>
References: <b82e2805-2368-43c6-9686-927fcf8731d6@gmail.com> <0de2a8a5-7f1d-4b9c-b3d8-5fc1c8c05f4c@gmail.com>
Subject: [PATCH v2 1/2] scsi: elx: efct: widen the response residual to s64
Date: Mon, 07 Dec 2026 13:47:44 -0300
Message-ID: <451827d0-2e96-4e04-a760-bb3c93f6700e@gmail.com>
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

The FCP_RSP residual in struct efct_scsi_cmd_resp and in
efct_scsi_send_resp() is an int, with the sign giving the direction
(positive = underrun, negative = overrun). The values put into it are
32-bit unsigned: FCP_DL (io->exp_xfer_len, taken from the FCP_CMND
without a bound) and LIO's residual_count. A count of 0x80000000 or more
wraps negative, so an underrun goes out as FCP_RESID_OVER and negating
INT_MIN overflows.

The second case is also reached through efct_lio_send_resp() and
efct_lio_queue_status(), where -cmd->residual_count negates the u32
before the conversion.

Make the residual s64, with explicit casts where it is computed, so the
whole 32-bit range keeps its sign. fr_resid on the wire is 32 bits, so
any magnitude up to U32_MAX still fits.

Reported-by: Sashiko AI review <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250423@kernel.org/
Fixes: 3e6414003bf9 ("scsi: elx: efct: SCSI I/O handling routines")
Fixes: 692e5d73a811 ("scsi: elx: efct: LIO backend interface routines")
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/scsi/elx/efct/efct_lio.c  | 4 ++--
 drivers/scsi/elx/efct/efct_scsi.c | 4 ++--
 drivers/scsi/elx/efct/efct_scsi.h | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/scsi/elx/efct/efct_lio.c b/drivers/scsi/elx/efct/efct_lio.c
index 67d686dd6..e502f9b13 100644
--- a/drivers/scsi/elx/efct/efct_lio.c
+++ b/drivers/scsi/elx/efct/efct_lio.c
@@ -551,7 +551,7 @@ efct_lio_send_resp(struct efct_io *io, enum efct_scsi_io_status scsi_status,
 
 	/* Check for residual underrun or overrun */
 	if (cmd->se_cmd_flags & SCF_OVERFLOW_BIT)
-		rsp.residual = -cmd->residual_count;
+		rsp.residual = -(s64)cmd->residual_count;
 	else if (cmd->se_cmd_flags & SCF_UNDERFLOW_BIT)
 		rsp.residual = cmd->residual_count;
 
@@ -672,7 +672,7 @@ efct_lio_queue_status(struct se_cmd *cmd)
 	 * underrun to recognize in HW
 	 */
 	if (cmd->se_cmd_flags & SCF_OVERFLOW_BIT)
-		rsp.residual = -cmd->residual_count;
+		rsp.residual = -(s64)cmd->residual_count;
 	else if (cmd->se_cmd_flags & SCF_UNDERFLOW_BIT)
 		rsp.residual = cmd->residual_count;
 
diff --git a/drivers/scsi/elx/efct/efct_scsi.c b/drivers/scsi/elx/efct/efct_scsi.c
index afb154992..17f3fc048 100644
--- a/drivers/scsi/elx/efct/efct_scsi.c
+++ b/drivers/scsi/elx/efct/efct_scsi.c
@@ -733,7 +733,7 @@ efct_scsi_send_resp(struct efct_io *io, u32 flags,
 		    efct_scsi_io_cb_t cb, void *arg)
 {
 	struct efct *efct;
-	int residual;
+	s64 residual;
 	/* Always try auto resp */
 	bool auto_resp = true;
 	u8 scsi_status = 0;
@@ -750,7 +750,7 @@ efct_scsi_send_resp(struct efct_io *io, u32 flags,
 		sense_data_length = rsp->sense_data_length;
 		residual = rsp->residual;
 	} else {
-		residual = io->exp_xfer_len - io->transferred;
+		residual = (s64)io->exp_xfer_len - (s64)io->transferred;
 	}
 
 	io->wire_len = 0;
diff --git a/drivers/scsi/elx/efct/efct_scsi.h b/drivers/scsi/elx/efct/efct_scsi.h
index b04faffa3..929ee3e0f 100644
--- a/drivers/scsi/elx/efct/efct_scsi.h
+++ b/drivers/scsi/elx/efct/efct_scsi.h
@@ -48,7 +48,7 @@ struct efct_scsi_cmd_resp {
 	u32 response_data_length;
 	u8 *sense_data;
 	u32 sense_data_length;
-	int residual;
+	s64 residual;
 	u32 response_wire_length;
 };
 
-- 
2.55.0


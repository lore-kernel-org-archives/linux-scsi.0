Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785290;
	b=cEYnfsK8ChKhJRsLtwHu0tnRwZONtdO2hAJ7wZH8pB4pMtXo6wZ+zvLNuW0ciHmamVOI
	 378i34ph7Y53V6xGTBgYElPTj3yyAZNN/PkQ64mE+/4VRggEMFHLlqMgp9EvdZ+pCUnVB
	 G0pPWCRUz+Qlvwa0NIFyZXSC5XnrFEVvmYqXFN3fWV1dNWRkQgjAG0u89wvt/8SPM1878
	 EXkG5ANN94NyO2v9dtbmCL/RsYwek+B15oiPVe1BAdPVhngyewETH/ExtNDL4gSLJYc0R
	 R8VG2FNGL4HsnpKkEsGMOs3ooqZr2AyF74SyPGRswVCkoZW+uwoAOb7PC3Pe3X3Q2Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fQGSqw0DKHVbv4ZKDih01tQTg1kZ+XUS8k/Gg2IffhQ=;
	b=OPxnwYoJg2I49dokgazn0Y/H77zINJg3+J4qYu6HIojV7E20qNMsJ0c2tIk2GfD1thpe
	 0Ug0sxLgbPxegJd+Mc9d+v4uyJUhcJigz9Ys6ckLdT5Mf8wKCBEoda4VdRGraR1hMnU+O
	 +5x1ciaw2DKMkwtiaoLqrggUENvArjbQpjn+n+NkhLrYU6zUULUxiyETq3/P8DXefCNpc
	 Bq0Z8RjtL4UvGskec7bFKBvqtNWHnD0N4HA7jxbs2lWY8ZjJQ4sOKZcHfTuWkPuVKmM5w
	 NTnnE6XErKlsPS1+eHOUGpV2IIIS0F35tdF/utO9Mr3wdhDR+2wzTH1vD57xNChVztA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=Vp0yi3Io;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AEB1606A338
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 03:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AEB1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=Vp0yi3Io
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso269900f8f.1
        for <linux-scsi@vger.kernel.org>; Tue, 08 Dec 2026 19:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796785289; x=1797390089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fQGSqw0DKHVbv4ZKDih01tQTg1kZ+XUS8k/Gg2IffhQ=;
        b=Vp0yi3IouM/fkpdc0CFLMk7iQfGiUsEUkHIReOdSbBltdeHzfuO3YyLxZQPJjvcerK
         XyUrRb+Ysc0q9blG/0/nQTfiPO1WvrHHCoF1gbFZMuNr/TGHGdCqZMLXpCe43Ke1ePT8
         LdWJf7SEOnHx5+mmveiMuyOEt9XdX+v78NhbNl2OS9PbmSfKnXONJF811eENoG2sjjVE
         gB6a2CshaNzIDSVWneZuZkRqGPpj70XIj2ywwWB/GZLO6F9veNM83qvxH7uEahtf5zoa
         8DpOsHpqzII/56mB26wGPr9qj97cED+7lj/Qxn1gPqr+YMF+p08AnwsKm+KtAARIMoqi
         sibA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785289; x=1797390089;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fQGSqw0DKHVbv4ZKDih01tQTg1kZ+XUS8k/Gg2IffhQ=;
        b=K81x/O6UhVXMVvo8POk3Y9w2BBIKMBkw0ELNVD1GHj3898C6mPEVaXUMDBzPVoBnJk
         DRPARu5orUeq/8Ux6yQs+YjlQ0EGBEJaRbL1E1anBiDbXlJEYHLpogbEWJ4xHXT2cIQb
         4/XdvJWHMCbXXzHU7pnqv9yYrPpofm5evaKijJMtcvWvmWSTA1Z91PlosPu0/8Jsohxe
         0/52XbMf6kQy5X7ujx8sk6Q8F64ZfwbktXb/x+K7VtcSA7dYKF/zHHz14kuyaxGGNjlu
         1MI60Zoj3Fd180ALcgONrLS6+sH5pqKSFIdO0sNlWTmfFl3AeHrSEGsLwxNVGrsDN+3f
         /ciA==
X-Gm-Message-State: AB4q+uED/+t2ssyej2ew52S15JYLNIABH0zmn09syFm7mEaJwFfdaY15
	tOWzmAGUyds8ZCCD6IGvhXMTQH0uPZxXNPem6ne7KmlFfC60z50yHlGvZTZoq7l0lXY=
X-Gm-Gg: AZFdTZdi8936vYmfclg0BOVKCvWXv3uNv37mmxhlpY21HItEgZELAfyEirZZqgB5lk9
	fCcBOjhXzUe+Fd4Uu3i63frBRILnp5k+bblXZKWXmoNHvxpqJRLukWvNTB8w91UdaNifM5m69qu
	90zqIToPLZZwmLVsZvcXZh/GxU4I6dg+l4ELcS31hH6D2Vps8QfkzDm61rvji7Q0jRQ+K7mI2xy
	rfYarV+jO4emyDVYTSnsYXC21epoA0oV4hVGeKYsWADQzOj7B27HIGoCqgTn9Cn3KumU1UPmYyz
	pl+7d4Lt+JqcFpe64EP0SfRDcYSxnuRJ0VVV6y1Y/U3k20Kg102jxHE/Ehl/9UYFU9bR1NRp3vJ
	4bW11ok+DoqKaXGaaqeZxwIOchA+tE6BtNBAHszUnRpd6QO9wcwmBrbhPilGEkenru7F4yJlTxb
	N0mT1QCtMC0D39ziH1QBBgmUJGJUXhXDOmTObNJDUu/3lZkAtnTffJvgPSr3QnVeBMGKG5e4Owl
	FaZJB3ewtMy3wVfFdvsszWzEGm7YdAvtEz/1Dwrc+q1hMAktvh1Eu/kdtIncHxFWDpHuxbDEgI1
	m5wTYDh2jJShKbuGOe65YWstbagh04S8AUi7vm45eiwtMtYKS0UwDVBhAU5SB5ML4MOAJN9we5s
	czirX0qR97+q7VqvRpOvynWo+Usyo3efXSujYyI45QfNEFk9R41awJVnyX5K/qQ0Dbhdptfhmct
	SE61Bb8Ai1kXFhNcDr60Lqcz2JhQ==
X-Received: by 2002:a05:6000:2483:b0:4a5:a777:b5df with SMTP id ffacd0b85a97d-4e03aa12641mr2898874f8f.0.1796785289079;
        Tue, 08 Dec 2026 19:01:29 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671642sm2846664f8f.26.2026.12.08.19.01.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 19:01:28 -0800 (PST)
From: =?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>
To: mkp@kernel.org,
	sagi@grimberg.me,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	=?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] scsi: target: iscsi: free the previous part of a SendTargets response
Date: Wed,  9 Dec 2026 02:55:42 +0000
Message-ID: <20261209025542.89773-4-tomas@solveintelligence.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209025542.89773-1-tomas@solveintelligence.com>
References: <20261209025542.89773-1-tomas@solveintelligence.com>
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

iscsit_build_sendtargets_response() allocates a buffer of up to 32 KiB
for every part of a SendTargets response and stores it in cmd->buf_ptr.
The buffer of the previous part is still there and is leaked.

The next part is only built once the previous Text Response has been
sent and, with isert, unmapped (see the first patch of this series), so
free the old buffer before storing the new one.

Fixes: e4f4e8016e68 ("iscsi/iser-target: Support multi-sequence sendtargets text response")
Cc: stable@vger.kernel.org
Signed-off-by: Tomás Perestrelo <tomas@solveintelligence.com>
---
 drivers/target/iscsi/iscsi_target.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 06b8e3702..5652f2506 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -3462,6 +3462,8 @@ iscsit_build_sendtargets_response(struct iscsit_cmd *cmd,
 	}
 	spin_unlock(&tiqn_lock);
 
+	/* The previous part of the response has been sent. */
+	kfree(cmd->buf_ptr);
 	cmd->buf_ptr = payload;
 
 	return payload_len;
-- 
2.47.3


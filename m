Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777573;
	b=PJATetLfGu9xDRo9NybB1pKrjZR2msZyAn2nw37K/foBJB2i3vTLjis7Arz7uDwwIueA
	 f0MazpLqqny1QWme2Ka6AX5v4s13d0VRmnc0P253g28B7WNKcFMUhdcwAMLjdHjWz6aFo
	 2WmfKWfxmk6nXWN556Y7HIxosrsUMCI2yp1iBMbNTh2dTgpWdlLQU/pAr/XT/nT4e/9Yy
	 cPboV1R6XXh0ecR7V0v40rUjC5s615dNZoVgKc/5A/NHcAXMIpcGY1Wgbn6lhgvvSUaQP
	 Jnx3OutdzCwRJkcxUPVtOK4BW31yMgt4NRIaXqLovfFCXWXwSJ9mWZGOzoCptKg+frg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZcP05lmi+k28SagDCO7W/KdMgUP1tp1tv2+3zLlY9e0=;
	b=WDdMOfD5miFHgMv2oWm17vscPs10/nBka7pPKIHobyr0F4hfNnJfEADm4TPssaGv7ofb
	 XHEpBn3FXcQ6ua+NXH98mVEMA7aVjt5heymwdi5+MeZ3NYGEtUbm+kCG1s6DjovK+m3wZ
	 tP+DSYuGI3S2Me55iK1/S0XjLiHvOmYAyDQ5J+kArQK1hZSJElPf/0VqnaiTmtiox9VaD
	 DstRqB1FbxUYxy1x5VvRldRubOPEeLW18sf0cAGm9IBc8Voxvao6YuSW+Ln4VleDY6K0y
	 b/H84/w7sZcfFnTQgqyZjTKmiA3SHB/1vxaJ0lMEFSlvSv3MzXNL7iBpD2fBBDW6P5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=lL8Ph5Iv;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D5C606A330
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 00:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34D5C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=lL8Ph5Iv
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491846221ffso370995f8f.3
        for <linux-scsi@vger.kernel.org>; Tue, 08 Dec 2026 16:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796777572; x=1797382372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZcP05lmi+k28SagDCO7W/KdMgUP1tp1tv2+3zLlY9e0=;
        b=lL8Ph5IviSywttpod4wvAlE65qsbQnhSky6LEiKDO3J/Gksc8Otzf8nfSxSM34ZNVh
         MyHaKfZMLrE/imhiYZTG27vw7x4FbmoEOFYqiYL2ar5cEESKrI3VM9Y4aRnlrc9zu//s
         hDNNBLvvpAmS2+Tx6B1CBhFWodCEBfwkF1bZ+XU10Bkgm41W/u7dQT2tNFdtVpxIHKfm
         h70KXz6TUhiqzzqcEk41OqAClqkpG6st0ZmJkC1AO/akgKQk3sueREIuWsXoFoy8Ks/d
         zgQdCuEslfJdFVxYSW2eXbITbf07uHlRwuksxu9RuYjdK/HD65r/zKiaW98KUboeDLSb
         GMoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796777572; x=1797382372;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZcP05lmi+k28SagDCO7W/KdMgUP1tp1tv2+3zLlY9e0=;
        b=YPimn5D51dJgR7W/IHO/uKL89QrVstDEQCe90lCuQItdid1SMtNrtXbBLzfd2HPKXS
         jqEVbfcVT1w0ul1wFh5kxLkFqAlgBiPaHWOJNofTCWvn0NkN2W/XV/UUSxEPt/ZbFidq
         /UvpNr/PCgytStKyAP2Jl7Wp4XT2YyP1oL4zvGV/LfCOd3CsF/DY90S68m5J7hwkuuFZ
         9jgigo9H12BWhLsEKwvlNDsTFjVKoj7xvgkKynUi+laASMo3Kx9RRXmsvAr9zas0+lmk
         1Vmmc4f91ue3WAOFLgCcEu+MKN0XmeUHOrwhU53pzfIiC4N0yy7yMTLOKD9dUvWSrdwQ
         7sLQ==
X-Gm-Message-State: AB4q+uGriztVSJ0rHBcuO4px2n+3PonsTnbJBk6u/H+zqhJjZPgz9FFY
	IY1ZGUk+FRS+ITN+2/zvEs2LrLXhrohl14tJZugoL9BiUkYcf35Q1nWRSeYkhvCzVIY=
X-Gm-Gg: AZFdTZeo7gwl/y3pvb+pfdfuHchh81s5TzrgShIJYUWOckvCy+YzQTN7UGlBiryi8i4
	QJaK5kdH3ixTdcTFPnxfJTqpzarVwQ4+z+zhTysubjIsxkm1omp7wTOWtqH2G04eNuKFraH1f0j
	KaRcc8DrRrk2+D2qSL5nyEGOqShx7OP+LqRGjDOWeVoHMG4MlDdyrK0FcAAiZWj6nWx3dn2fU2D
	w+6jDneuvb2bil3eBkkQHaa9eCLWNiOfOFq7V/dONjZPLAPdk/RTlhEfMV718lI4mqa9LcYwKUk
	swQjzhncK1+igx1KCg9yPP4eKZwTba8zC35XxXjUXEIvDXuOmn4YY3PcUcsyxqO5qTU90V7CpZ2
	Yvmh/NtTMsI+JcXknORMtdXbCoGvG0C5glqGocZJY63GpoznMdUE8Fz9LUtWeeDwVhpRiK4nO1N
	rT03HHgSbbZQq7q/Oq2TJJn5cc4rhLhfCZyRR3NtstPHuJM9m71alIiowmpVNsVR7I0DHn3MxUt
	uq2HElUxPNpMlf+cy/vz4dyJ84Cnf0RBmIRoClX9I3yddfowlQOM0UOvjzNw5YKnRMVWxNiPkF5
	lZk9Kt1MQZb6Vt+mjssxkgI2sQLkqBgyQmfTsNAlzJOvPY3Il+2qCiGi9DqscmCvOfyYnVyN1To
	1XUIM4S0arrg/YEH7mlvkesZ5G5KY30dKCajVVDcc6p6tkFJ1uobWMZnBz0R5Garcdiai0XPGGw
	lER5wNhyMbX+OXO3MMGTTLk0B6lg==
X-Received: by 2002:a05:6000:2798:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4e04b7820a1mr1087213f8f.27.1796777571757;
        Tue, 08 Dec 2026 16:52:51 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm2856613f8f.2.2026.12.08.16.52.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 16:52:50 -0800 (PST)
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
Subject: [PATCH 3/3] scsi: target: iscsi: free the previous part of a SendTargets response
Date: Wed,  9 Dec 2026 00:52:36 +0000
Message-ID: <20261209005237.41766-4-tomas@solveintelligence.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209005237.41766-1-tomas@solveintelligence.com>
References: <20261209005237.41766-1-tomas@solveintelligence.com>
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
sent, so free the old buffer before storing the new one.

Fixes: e4f4e8016e68 ("iscsi/iser-target: Support multi-sequence sendtargets text response")
Cc: stable@vger.kernel.org
Signed-off-by: Tomás Perestrelo <tomas@solveintelligence.com>
---
 drivers/target/iscsi/iscsi_target.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index fb444b5a8..3ef8c9bab 100644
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


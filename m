Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255486;
	b=alfuX5HA6/q3Tth4HIoC8M6SQHYgSVQEXZUCYybHLehQ4o59B+gnF7/KE6ztLY0EQ80O
	 +Dajfvj6xVeHZz62H3ho8XRfRGLgff5xJTCTpqe/JujmltXtH5uWn5vCFyM94pF5uh/nY
	 ed7M5KDOsuY0bIjb+s1FWVnmrr6OakJZnSTWfCvjVVMrn5A1Mq0Ms12To6xhAUBdm293B
	 UAIKk2Q+V28+WTPlLlyJXxTaJTS+laXgir7evoDImd6/IWfkA52zrMRp4AIAQqSMhitIr
	 HVDYOEPL8un63bO2/6saFORA1zDjP5IF9xuPenT/Tzu9GCHPITUj9sCNuGyDGwMbfLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Z+Nr6ZmUiD6nPUF1NvsiN4N1NwSe9/cYbAUnXGFkxI=;
	b=F/S8+ya8f0gYK2KrhAZrAM/gOPosUpEZSH9Ofy1axDpRs0+LWwnABLsxOqJiNaZMb+eJ
	 HoIvS49oM4PAXK5MotV/Sw54X1Bg8e/NxQbhA4NJVb+XxNXhzAh74GvmfUrPdX8zyLzpn
	 Q9DkIBMsDK742W6edBt4/o/RAe7epPe1Kd+iGYbTvTj6twpPuGteDM1Oi/BoK+rSB3+vA
	 Gq34HaNtGq4pk+A9GgSHj0mWBs6L7ApPET2HkCXll9Kae+9O2I50FmWWOiXEtw64cUo1B
	 j3xpvc95Uus4K3lyEWHfalKz3DLD5hspRXB3v6firs4gcYzVmJiFQ9f8b3HXzX37sHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kgXl6Yl4;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AF2606A335
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 23:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21AF2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kgXl6Yl4
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3adfb744fa6so11643971fa.2
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 15:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796255484; x=1796860284; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Z+Nr6ZmUiD6nPUF1NvsiN4N1NwSe9/cYbAUnXGFkxI=;
        b=kgXl6Yl4JYZ4dnzVxXNjVtckqgb1z9nobS64X8/1Upcq+NOTDWGgvTaezArfKTLTJB
         TtD59/UKzpfIzksI+h+BQjvTGoWc1yPGdTHLzgcTz+p+CUVz4mj3BYwW7mCyDw7G1MS5
         st2rtMrFtebd3f51xcO2f2qYOnJJko26Q4+3SR3mWnePLmkvTlXGSqzLMED8B8t3d3it
         U4Slzp85gmSXFdf9i824XrS3LaaDZRrxBglomoRoMLT39OSLDR48EaXzXhuao6omcmKm
         soBuQEKvi0vwP5/UGUtegUUlcYtYeQmFAjnIFCi4ZFeHUByUnJK4ifZoEgPoVjPwxsHM
         einA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255484; x=1796860284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Z+Nr6ZmUiD6nPUF1NvsiN4N1NwSe9/cYbAUnXGFkxI=;
        b=EzzpMtAs0kmgaLT11L6rgq4H9zjPok1Izg4Lv3f+bAy/8IdoNeM9+AOXnHilKDrOEA
         bz17HAoOHUiWNW7DzY8qmFLjSnjPg5porLGH17M18DbJXG9cm335Ey5ORw7uGaU/GRqr
         J1AuC+VdbC9Rui3nryPiJQ3vkInK0Cph0kt1/AS8WOMci3A7CHjzYutuzqD57Jo15nFw
         OQJYlz1JkZXKrQVl4ZB/MnL6K0MMVtBG1QexwaJyWNlDSkQR8aN6783rE7/ZwJab0wUw
         4bThokBq1ax4CtCewoMl4RrPvRaJEtL8sdXta4zyeAMg3q5zYVbKZ1/Xj1/JUuxm77eB
         /LSA==
X-Forwarded-Encrypted: i=1; AL+hErFE36byBkr6f376k4u8srEH1+elU27H1raFUmeOJkc2DMWrav2w7Oii2vHD4V6CnAaDUnRUb+6PDDMk@vger.kernel.org
X-Gm-Message-State: APuU4Z/+WQtXuLTcMbmL6G87ilwrZOJyc+rQzUO7rpYKALIHn5htFokt
	A59zTGiXABR3lEFMt/wWSAg3+o4tGt76+2l1/SP1RSDi0sYHPMOD4xJ2uQlstjZSd8o/iRMPsvE
	FBprDSsQ=
X-Gm-Gg: AZFdTZeUD0M3v/jehovrorVtNPj6gVYs5qurge6F7wqu+b/OpjCflqsYSws5mzgZX7c
	3Y7RRzeRu7rCWeUYnyTtJAvnE9vN9qWbC5Lyen4XY9+EnUyEggFC3KdW+6019jlMdXySdj8GWEE
	6x7jArKsxmmVxlZ5DGxD7YjYNDPeG4TKFwlmAgiKNd1gGMuuIoUZyZlqPBSoeFRkg96di6diVS8
	5B2F9IdTWEqZ+e0DuLJ/k37ZebHb0bqcG+WaZ3JVCeRykQ2v8FtmWJXG+WNKUD+piXOdNerYffi
	SsZ3RNJ6inxFIqPF/PitIk7kOGjGBVA9qjl2kK50eamKK2YjcxHXndIrEp70f1QKRmWV1D9nndO
	/htf9q/uNSSTn7x4nQ5cP/6DkQztB52KJ+LSBAJkUp9EzlnvIF+a2OeSAzaaz4XsxyctCuZC8Qm
	0qX3cdk5VwPOJ6mg8yPj4y6dEUsDEx761/8z76vX6vxFwvIO7UgfIzElESQmcIyMP3dfWx2999n
	2s1tnXhQeu47tjrFrpFZ8nnqMWslh8ZLzvvDqrjrVngqp9oYmRg5qgCsBel4d4XmXG1dS861Rpv
	j5UAayf1j6fFY1Hm1dGn8R6rJmS0o+Snk47T7uKKP1pn0D7/RySoiGht+zqmgaXRHihA8A==
X-Received: by 2002:a05:6512:260a:b0:5bf:ba43:fa67 with SMTP id 2adb3069b0e04-5c37b697705mr4240e87.6.1796255484344;
        Wed, 02 Dec 2026 15:51:24 -0800 (PST)
Received: from thyme (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcf332c9sm10148888e87.7.2026.12.02.15.51.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:51:23 -0800 (PST)
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH 2/3] scsi: ufs: core: Enter hibern8 in ufshcd_gate_work() only on an active link
Date: Thu,  3 Dec 2026 01:51:12 +0200
Message-ID: <20261202235113.1632498-3-vladimir.zapolskiy@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202235113.1632498-1-vladimir.zapolskiy@linaro.org>
References: <20261202235113.1632498-1-vladimir.zapolskiy@linaro.org>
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

ufshcd_gate_work() sends DME_HIBERNATE_ENTER without checking the link
state, while ufshcd_ungate_work() exits hibern8 only if the link is in
hibern8. After a failed W-LUN resume left the link in hibern8, the gate
work caused a UIC error, a 500 ms power mode change timeout and an error
handler run.

Enter hibern8 only if the link is active, otherwise only gate the clocks.

Fixes: 1ab27c9cf8b6 ("ufs: Add support for clock gating")
Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
---
 drivers/ufs/core/ufshcd.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 3ec8e27df554..eedd74d7dbdd 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -2091,7 +2091,8 @@ static void ufshcd_gate_work(struct work_struct *work)
 	}
 
 	/* put the link into hibern8 mode before turning off clocks */
-	if (ufshcd_can_hibern8_during_gating(hba)) {
+	if (ufshcd_can_hibern8_during_gating(hba) &&
+	    ufshcd_is_link_active(hba)) {
 		ret = ufshcd_uic_hibern8_enter(hba);
 		if (ret) {
 			hba->clk_gating.state = CLKS_ON;
-- 
2.53.0


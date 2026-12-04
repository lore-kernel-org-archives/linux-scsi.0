Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384573;
	b=t2frL9HzKKIVznf5nV6jmC4/+Az7pIdhk0zpdvW/5c00+vuvxXgD3gLtQCHeGjN62nF1
	 lJO7ULLmIV0R05bpi/s4kWwJ7/hroDoIRu7TbYKgRuvynO5CA0gTzGD/7i5JXBbIvEQOX
	 XTT5OXBsdqyM00cCYdOD4UId5H3wKhSmGLce1dyyPrxA/T16JhxKXin81IZCymujvKYfV
	 V1Qf5vk56VHNL5ZiyGWvqg7rTSM++XQa9xZS8KfFNXRq1eG2vZCcJ3k3lO8qNe6QPAPQM
	 WfigW4RYWctfL4vEb9kOIymRMLX22rdSjS/qPA2fyC/u9SLU1/sHyh6mw5vaFd7E/AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=IuC2mdF7LSjbL8lZ7v/GKeUviyaZU8rm17VKP/Slc2U=;
	b=SV1WoHxft1RaaE7ecfyMUSFXnFptSVuw+hBFELOlDVCQSgFxja8EfiukOGu1dQA99geH
	 a93vIa2HrwFz80fHjZP9OY7mNiH5d11JUUs4+i0UsjjwsyDfCcWBbHbFKoqGxdRPtqFc4
	 hBJKmIV0/yyjTecv8MW/EtrBxCRKDQe6RAT8eusEEGXOwcGXCB5DC+PtlgSwhMXSlk4Hu
	 ddMmHkMVc6qw6/MMZbUDwX4Sz8XIJ+AdFyIZzK2qOHRC+hM1/HudcdVvuW+iVek1yz+BG
	 NcjBqwu2MlR19YjnuUdPvW8aT5qOI8oPKUtME1EJnOqUNTbruUz1NbbSJ/v+Bd7K0Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D7K7PJyc;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1620E606A322
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 11:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1620E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D7K7PJyc
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869865a304so2526866eec.0
        for <linux-scsi@vger.kernel.org>; Fri, 04 Dec 2026 03:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796384572; x=1796989372; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IuC2mdF7LSjbL8lZ7v/GKeUviyaZU8rm17VKP/Slc2U=;
        b=D7K7PJycYy/fs15SbDx7cLpE1jFrd2mc9R1MWgLDxro4nBooLPWJOaqA9YCaI+eGnq
         v87zvYYKBrQpS3GT0yTSOwhb3Zv8FR+fbOiAhiZQbUvjWeIAwtHBKCcRLFYTkvrnvXWF
         B0YEOjcuJRoRLOWuEI9kiscq9ZoyeimcRIfNwG6QRaAIrAscZv8ADLdOjRY3YWXHtrss
         RqpqjkThi9lSzXUCA8Zj9VgdPcHVN6dqS9Riq+PTDCQWXwdND2ogBvw/PlnSvrzLl1In
         yGzNmnpD9wU6NAioXXT2SDve2V3YG/uYLRDbML+HWd0VV3MqABaQ1OAOMGy0ob6rqLNW
         sUmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384572; x=1796989372;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IuC2mdF7LSjbL8lZ7v/GKeUviyaZU8rm17VKP/Slc2U=;
        b=kn8p4Otc8EwEvZQEF3TYepLcpwbX4IUyzTn86jE6p8D0WVUH6no62IPWt6Hm0/TcQj
         Ee2tch11izSWaN6FJVKDGpLRgHh8PokXcjwNaHnwV3rFm3+C81j5+0ifHZsfDRSW85JA
         fHPj9CYHv0LvmX0T0zTCjC0RA8eHmeTiYPPEp5ZdrzQFivPUBrkLb1wWu6eb1E3PfcLq
         02/H4XalPenRK0lri7eLg9BIF+qDjWP3+3sbEj5zPi3zH22u+kM6+R85GO/2oLN7orwb
         06S3hUmYrXskj7Pfvkk4uh6uRSSFxOdOeoSy253fMQDfGwaHE3LT6GEoHfn5OfCo+6TU
         Y1pA==
X-Gm-Message-State: APuU4Z/RlpDXMdk0YvkGQrNylj14qsTTpR2Q9JwCyryXLgynP9HKTiWZ
	yofNYemSr4bx9xyKQDk35qyHXsknjK9bXdx36cWJw+5XXLmIVLFJvOVnvuU+sV684kE+J2bX3KH
	qBge8CHYhq/mBPMyYRR71U4dM7AIqrG7GSseG8WuWbpsDL0m4Qry8GcjR29bRAFV9TcRmzztfBf
	UVA406LsBhmRm4eqW0Svsskt4nsudw4O9+LlCnIFgLuyffcBS+Oci0
X-Received: from dydd11.prod.google.com ([2002:a05:693c:61cb:b0:36a:209:2e4])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:2a16:b0:386:a520:1029 with SMTP id 5a478bee46e88-387520d02cdmr1876987eec.9.1796384571850;
 Fri, 04 Dec 2026 03:42:51 -0800 (PST)
Date: Fri,  4 Dec 2026 19:42:47 +0800
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204114249.2115343-1-powenkao@google.com>
Subject: [PATCH 0/2] scsi: ufs: core: Support multi-run FOM averaging during
 TX EQTR
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Brian Kao <powenkao@google.com>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>, 
	Peter Wang <peter.wang@mediatek.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

Single-shot RX FOM measurements during UFS TX EQTR can exhibit
run-to-run jitter, causing suboptimal preset selection when nearby
presets have similar eye margins. This series adds configurable
multi-run FOM averaging and full-precision FOM sum ranking to TX EQTR.

Patch 1 factors the per-preset measurement steps out of
__ufshcd_tx_eqtr() into ufshcd_measure_tx_eqtr_fom() with no
functional change.

Patch 2 adds the txeq_meas_loops module parameter (default: 1, range:
1-100), repeats per-preset measurements with FOM sum ranking and
majority-vote pre-coding, counts failed RX_FOM reads as 0 against the
fixed meas_loops divisor while storing the averaged RX_FOM byte for
debugfs, and leaves preset selection unchanged at the default setting.

Brian Kao (2):
  scsi: ufs: core: Factor out TX EQTR preset measurement helper
  scsi: ufs: core: Support multi-run FOM averaging during TX EQTR

 drivers/ufs/core/ufs-txeq.c | 207 ++++++++++++++++++++++++++++++------
 1 file changed, 172 insertions(+), 35 deletions(-)


base-commit: 4ff20abe28d65a0c52f0b280008fcfb93c3ee2b2
-- 
2.56.1.987.g2ec0ab4260-goog


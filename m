Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181654;
	b=sJl9BTxKK3Xw35TLUNp3SK0FiWx43QWotxDFutM9/+YlIJdE0BaYO2TJAR1WCqToexmk
	 cFYK9oaivSRUIfqcpa7L4gfr97MbzZKyzIZO/e84SFuNu7j+dTNLiMLUYke+Ovmt4PEoY
	 HFRoxa194bfiX3me7B9l4L91GdvILlpcn37BTXvyKuTRj45XsqtL6c2ZSaLJJyPkvPlI0
	 TNJW0biUtpxtYorwaNImnA+TWKy8Mz0FzVitREtoLKDp622mb8zxNaLYKg1lsOU/UsMfR
	 cFyHIlvu1GjPFNfMFZTjJEIf5XQI4Go2AwSx05Di9c4+zWGkqoCF2A1lpsDVqJLHsGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:In-Reply-To:References:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=brsgZ2JztdjNEjuAA269CfeI/sh+cl5E+SGgBWhMXzE=;
	b=CiXo3lmTyaMgdsXKdToMPof6Qn1QVZd596oZft/Hu21zrVlc/8b/0duo2kOXOipTDTQs
	 6QR0nElwQEgjFUElxE/6pKDAk8q3vwlI+JGMDt9NlJRUeVLzncPfuntwQ1MZVbIowURrU
	 GePlxEG+O5xz9C8J5FPrZI+1E2e0OsVAOLNyhC/RdNK/qF6FiHBWvlwMgLuO8v2b671JU
	 JDEK+3xFl7Gcfp79+VC7D3LlrSGjBZaPO/V8cSFLlV7xxMfJ9Dca/KGKRjLEI3rVgexLJ
	 6dKbnHrqa1dXzq6TJiat/TCP5qvusEquMQKmyFCq0iR2mr1NKWuzclFIV/Org2r8AkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHbtQDnn;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D2A0606A327
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 17:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D2A0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHbtQDnn
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387609bc451so2273253eec.1
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 09:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181653; x=1797786453; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=brsgZ2JztdjNEjuAA269CfeI/sh+cl5E+SGgBWhMXzE=;
        b=xHbtQDnnEQ1QYyTrLzwZIco7mBj3/0juiO01AB3jgKX0zJf7F///k8ocgTq9s5Cd95
         Gdq+BpjvBITsk2vYtmjkB/5mVKgXwlTgHKg1BVwbzsd8ohP7DhkkMQoFIvvTCvou1dft
         BiRTuIZ+YeIVWpH+4OQEe5CeY1Q6n/rW8KObGXmDJ9pqLeQlwzSGUnTHWZuYhV9XZC6R
         tRhKdCau/tn6PfJFd78GNWp8LDIMIVk4T+grCTtty3MUg+GEMxc5+fZZFeiR3s4mZDo3
         c+xH5k7APliwPPQR779+8Tz86gWs3IwM/o08YYX5DmpyE9teU30fs/DmM+nyl5tSv3Bf
         krig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181653; x=1797786453;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=brsgZ2JztdjNEjuAA269CfeI/sh+cl5E+SGgBWhMXzE=;
        b=kr0SYgi1Gis13XAXU2Llj3oS60zDLiuw8JAI2YmoqON8gyjQTVVV4AqDcOv7HIoEzu
         6/7LdWDtRNeK7OHO1kMbGmorXIFoS4672AT+EiN8HJewJ9SJJDtcaiZJncPEIoZ3d/z6
         5Se8hAGVbW0vpobskgmZRGRqgGP823wmDpVs4d+8YJ77Lzs6NNrMFz1WciFHAtKB/CCO
         fVKwSJw2Lg6vKEf6rYkQgxlXYh0SqsGLCM1HR0jc7hLysyub770V7dfoI4ggPkodalro
         jV2EVB0lXXacD2isaC1RpAZTXRa+wqUkJUTsThU3QQy3T0yO7xWl8FsGNnz/DwliZwEO
         u/lg==
X-Forwarded-Encrypted: i=1; AL+hErG4fgJQNrQWHQq1oAtGDovKBiLEJn3ZcMquYrad/X2jYmR9pJhUoXqtafdmUpmzhB6DLBYOcUhBf4Tb@vger.kernel.org
X-Gm-Message-State: AB4q+uFA9KPcWoxi+g7WsC8ZJjDR17KCeLJ5rzShfvLErkC5ERJQj5qw
	H6C1b5buk6RpHRsh/AoTLMpQmGldPWhrHm5D8QSUnbGfTB6ZPx1+KDCg
X-Gm-Gg: AZFdTZdL7NwYnZLIZ0cWX8WPX/saNICvny6ULsECWl/YLUwyJSaqXQIwhJ8zh+FqYYn
	9HuT0xeN+qgmzeYVVQL6vmi+ryjrKNxWLVQ3qTg14VQDIvMELG0kpBwJ4g83R9kA/yDT2uGg/7p
	+lJOHGGyz+nEgFNkRx/kAqAyav1B2bNdCmc2pBrtpq3DVRryLm4A2W/kvpLdPst0qjhQvu/XpLS
	Lbv6uSRZ96XaohnAlFUaE33EvC9r80Gw3/WQfnsXEenqOPHPAblirnSnPwjVLlSRmDi957JJP+5
	NXFbkK3GOFCSnQ2SpcbZ2m58RYkDwG9MM3bpMEcSPmENkG8l+iNcYuWbTy+Bqyq6+vlH4YAbXFK
	DJE10F/EjlRz4kuyrwIBzGBOkcyuvqONKkXY0xq4YvplgxiP71O3nXt4hHkH+ZBtjiaOEXQFrAJ
	6LzvuPaujaZWycEFW06tPKx90qJ1eUETwKFidM8Uoki5C/lkBhny9U+7qQ18unsXgKE6J6AcrLB
	njMkfGqcYt8S+bJccCTuqAj0S/9QwkIV3dkqce/S0uZIkiXJCMHtpLpLcb1POMn1F8TaC4L5ZPR
	7UBU4lZT4Fr0jpQxdLp91tcY5BhSO6NUwsqmh6r/T83rKwhSzZDjK61rT4LrHqbxebU7SfgC
X-Received: by 2002:a05:7301:192c:b0:382:75b5:e77 with SMTP id 5a478bee46e88-389f496166amr4397807eec.25.1797181653094;
        Sun, 13 Dec 2026 09:07:33 -0800 (PST)
Received: from nb-x1-03 ([181.94.226.15])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d76efsm21822260eec.17.2026.12.13.09.07.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:07:32 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Ram Vegesna <ram.vegesna@broadcom.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>, "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <2e2c18bf-6600-487c-a96e-f592340d3af1@gmail.com>
References: <2e2c18bf-6600-487c-a96e-f592340d3af1@gmail.com>
Subject: [PATCH 2/2] scsi: elx: efct: Pass the filled SGE count for Data-In
Date: Sun, 13 Dec 2026 14:07:22 -0300
Message-ID: <9bb686be-d2cb-4dd4-95d4-20d641635091@gmail.com>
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

efct_lio_queue_data_in() stops filling sgl[] once transferred_len
reaches cmd->data_length, but then passes curcnt, the number of mapped
segments in the current batch, to efct_scsi_send_rd_data() instead of
cnt, the number of entries it filled.

Target core can reduce data_length on underflow
(target_complete_cmd_with_length() -> target_set_cmd_data_length())
without shrinking the original scatterlist, and
efct_lio_queue_data_in() then DMA-maps that scatterlist in full. The
counts differ when the shortened transfer ends before the last mapped
segment in the batch. The unused sgl[] entries can hold zero or stale
values. In the failures seen here, efct_hw_io_add_sge() rejected zero
entries ("bad parameter ... addr=0 length=0", "add sge failed cnt=2
rc=-5") and the initiator got CHECK CONDITION, 08/00 LOGICAL UNIT
COMMUNICATION FAILURE.

Seen with an mhVTL tape library (TCMU backstores) exported through
efct: READ ELEMENT STATUS with a 64 KiB allocation length failed 40
times out of 40, and PERSISTENT RESERVE IN with an 8 KiB allocation
length failed as well. With this change both succeed (40/40 and
120/120), a variable-block tape read into a larger buffer returns the
expected residual, and 64 MiB writes and reads still verify. The same
commands through tcm_qla2xxx were never affected.

For a read sent in several phases, cnt equals curcnt on every phase
but the last, so only the final phase changes.

Fixes: 692e5d73a811 ("scsi: elx: efct: LIO backend interface routines")
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/scsi/elx/efct/efct_lio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/elx/efct/efct_lio.c b/drivers/scsi/elx/efct/efct_lio.c
index 67d686dd6f..64197d0559 100644
--- a/drivers/scsi/elx/efct/efct_lio.c
+++ b/drivers/scsi/elx/efct/efct_lio.c
@@ -523,7 +523,7 @@ efct_lio_queue_data_in(struct se_cmd *cmd)
 
 	efct_set_lio_io_state(io, EFCT_LIO_STATE_SCSI_SEND_RD_DATA);
 
-	return efct_scsi_send_rd_data(io, flags, sgl, curcnt, length,
+	return efct_scsi_send_rd_data(io, flags, sgl, cnt, length,
 				    efct_lio_datamove_done, NULL);
 }
 
-- 
2.55.0


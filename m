Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181650;
	b=S+pHMFqh0/hn36mKOjFHWXAng7fARjCL3avIVINHqceRadxSViAybIMNvIWTs/ftljDF
	 m1iES3TaDv7l8dWNWqKt2DcbIcFR8azCS8PKSm4fdvlgqOJkT9aOdOgRQZnrSS41j2kRE
	 aIYYcNXi8SG9+Q0lE6STfoVOloujtV27dHfXNRgUQKs6l9oZoKvSkFiQg0/m4x8VE6v/a
	 p1XJP/DGpqzA1mTBtDUpS+Z3XCD9pXnWjNxNYABBKj91vgbbqEsy6GGjLBlMUa8tP7LUO
	 +8vKlz9EKADgZ1GKauyeYdNYIqSMER21QwpWHjWT7WjOrZEbhTqShZrqJfgVzc7lSnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:In-Reply-To:References:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tQ6N3q0SQinDfOCFqG4Tg0iHIql+AyPMje4T0hTwWVM=;
	b=rvTl49MhaaH5F0om5x+bYIuXzGVIPWSDfjpzbMD20Smk4JFOpmjDY46OmLz8iJetn0nw
	 zoltvBK+QvcrntvE5PCVAUA4H/dcBk5UaPzDLHYEb3HfvImmTCYnFkgb+S3QuYRy0C1uA
	 7AP/30j81G3gJnXwDSR8l4tCm6VJtfLeNUzQ9CGpiDfHwzjqxz6siZnWstxiczDC0eN0+
	 bvtoJSqVdbnT929+28r4kI/EMFNArPqYD81ovOKHYff6l3iaZqkAhEr0rY1NeAhLIE5h9
	 mjdlYODCLjMFpzOEl44K1LEBRru5IEfkeHsc0qP9Ioy5qfxvMu9uWWOua9A5npuEpwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAVZIWJI;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A467606A329
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 17:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A467606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAVZIWJI
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3874cf7625cso2759272eec.0
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 09:07:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181649; x=1797786449; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tQ6N3q0SQinDfOCFqG4Tg0iHIql+AyPMje4T0hTwWVM=;
        b=yAVZIWJIKgPrKMHHg0kDauVwVTCUfmNJNdMyO3xAH0Zk6bG2/5WB83J8AebKBm1xBh
         h2uE0RHQFklSI5rp6vOq0yYgGAFcOOca0HKN2qhbkAPToRh2mU+H9LtP93IVl6TlFk5g
         7HSa72wlfOGlkQLCBsUW+AU5N86ZnLMFsKrQICqOcTTMd9Mzs0xEXoqQ8ynSl1+jvk/M
         jp1jThWoROeDXjR/DYq7SmhYIanfEwNwddylIjho/7abnFZN0QjtM+FIYpuD0S96c98r
         DkUhxYN3GikzCAiOyw8QiTUdJilXI/yv/ddaFnlZfEJzsAAL62Kxlv1Yi+zniwEZWQJM
         kRBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181649; x=1797786449;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tQ6N3q0SQinDfOCFqG4Tg0iHIql+AyPMje4T0hTwWVM=;
        b=lLxISRL8g/uJDQWtX2/kUBDwKUXTHE4n6KkFaKDPU8ea1jt5XHaiiHqCJUOgMFncrR
         kfCqXN2AJobfyp02pSYGESW4ybsEz1qKeGJRzwCE1EbIVAFPlvug2ohktv37qT/B4Rdf
         or5eii5CZoI4YDFkWe3JAmXz8+aP1iOYQ1i4oCXRMOexdXL1I5WejpZ6fjbzaY/BIqDT
         2444IjsuMhZcIkUQhhmT7Mfj4vUBxhYRsOHXsjvo2aYOba80WkdU85b6CeGWUZ7Lt9xd
         oViJ4CN6RbDz/1CptFGrKr1Ws4i3/AbqO+p/PwDYsKCHyQh6ruxokshVIBlRZzuPQDsj
         YkGw==
X-Forwarded-Encrypted: i=1; AL+hErHrGCxPDXZOwXfkFQdzvWKHI2Q9pdgxqQWM8VOJCJSnR4oyN2G6z7zBaE9lqzohemeRWPlp4NDLNUqJ@vger.kernel.org
X-Gm-Message-State: APuU4Z8AWcx/oApWS5mvOuM/gYoqGyR6VfXSBGyh3ld3s45PhXNt9d4+
	xCh6/vKQdcpfqZrK/41W57r3eKFLyK5EQcOesapMzyeQzjrZDO5szZdJ
X-Gm-Gg: AZFdTZfV+9FctG+L1CNQKaMFlwYIZ7cY+722qB2KkIEEplUOerjYyrRopYQxMofQs+w
	sIvCDKg/j2gDt5VHeNVXNKmB6BnfilcjHUsEX5prGSXp5lAb9J9EzWlX3sohfdE1/cglODMXiqK
	O1TJzGSEZqDRlsUG+RUzI5hph2TYnawy7ClRdTuLls/ItSPkb8CsUyVGn62CI0MDxQFeHfjHWm1
	ermL+9IOTZr63Ks+GlT71v7NArzkwclW/KpUWm2t6h9jq6kxoA82nb5NP+FF3vYuNBZQjRK2//G
	Q5du/zU8lEQB333tMJVMhNBlvEhHSnaehpzQi4F+MfEHVQhsvRhp//rcVuQdP+78MpzA9scXMFC
	edTfBrDPt5S2K5iPVCsF29ruA1YIgxXcyde0rpWMfSIJUCyHdswvbjJ9LGJ1IYwjVBskkmfR0sl
	g/FREP28elVZbUCdRJvrtbpCZ8dmoVU9ptKwDUY+YMeMpU6TIzDz3Xu5OuGogEdMUjSUDHJpLes
	EpMQBgU8k8T4e0QxPPRa2MI13EOFRlV/pyv84xvEZXNS7o1L9ZEGU2mNG+2e2iBxFHgf5I6+od3
	twkMU9UG+/iC9c06bzsvRZBHUKuNHc6CjkxhrWgzXM9r32p8USpspEyAxGp+UthGj4vlLNw=
X-Received: by 2002:a05:7300:5b89:b0:387:490c:a366 with SMTP id 5a478bee46e88-389fc9b2ffbmr4902582eec.41.1797181649355;
        Sun, 13 Dec 2026 09:07:29 -0800 (PST)
Received: from nb-x1-03 ([181.94.226.15])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm24517715eec.19.2026.12.13.09.07.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:07:28 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Ram Vegesna <ram.vegesna@broadcom.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>, "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <2e2c18bf-6600-487c-a96e-f592340d3af1@gmail.com>
References: <2e2c18bf-6600-487c-a96e-f592340d3af1@gmail.com>
Subject: [PATCH 1/2] scsi: elx: libefc: Compare WWPNs when picking the point-to-point winner
Date: Sun, 13 Dec 2026 14:07:22 -0300
Message-ID: <a7a29822-df53-4bf0-a10d-e994df20de74@gmail.com>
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

On a point-to-point link, the port with the higher N_Port_Name sends
PLOGI after FLOGI; lpfc implements this rule in
lpfc_cmpl_els_flogi_nport(). efc_rnode_is_winner() compares the local
WWPN with efc_get_wwpn(), but efc_get_wwpn() returns the remote port's
WWNN (fl_wwnn), not its WWPN.

When the peer's WWPN is lower than the local WWPN but the peer's WWNN
is higher, efct decides the remote wins and waits, the peer decides
efct wins and waits, and no PLOGI is ever sent: the link stays up with
no session.

Seen with an efct target (LPe31004, WWPN 10:00:00:90:fa:cc:8d:7c)
directly cabled to an lpfc initiator (LPe16002, WWPN
10:00:00:90:fa:73:80:94, WWNN 20:00:00:90:fa:73:80:94). With this
change the lpfc initiator logs in straight away. A QLogic peer with a
higher WWPN and WWNN was unaffected, since both compares agree there.

efc_get_wwpn() has a single caller, so this covers both the received
and the completed FLOGI. The "r:" debug message prints fl_wwpn, not
the value the comparison used, so the debug log did not show the
mismatch.

Fixes: ffc3d500930f ("scsi: elx: libefc: Fabric node state machine interfaces")
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/scsi/elx/libefc/efc_fabric.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/elx/libefc/efc_fabric.c b/drivers/scsi/elx/libefc/efc_fabric.c
index 12e82deb2a..193781d0e9 100644
--- a/drivers/scsi/elx/libefc/efc_fabric.c
+++ b/drivers/scsi/elx/libefc/efc_fabric.c
@@ -1083,7 +1083,7 @@ __efc_fabctl_wait_ls_acc_cmpl(struct efc_sm_ctx *ctx,
 static uint64_t
 efc_get_wwpn(struct fc_els_flogi *sp)
 {
-	return be64_to_cpu(sp->fl_wwnn);
+	return be64_to_cpu(sp->fl_wwpn);
 }
 
 static int
-- 
2.55.0


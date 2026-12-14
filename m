Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272011;
	b=0sqYR9pHBZgpXEQgh4DP0aVW8ONksoEu6Bw0/za4GERXUUMBeDFXDrzWjT67+ZiA4TKQ
	 IsYHpXtyGUkwvpkBm0p/b0MKiMEE4Gp96jrwum9ey1QWeWj4exiW9Xrdafzjf4gSp+Kuv
	 NOhmMGN8WiNTF1zABl+xIVH/uvXg9Uww2hCmvo3WWgl76GUMnUII4TQIzkJIBFCzV6E0d
	 t1yGya4MeeNkH1ErjlVYJUj0gwszkC3x0e6W6qzgNlPOv1GazKvIjk07yBUZvCDCr5jq3
	 43RMInGcxYhSvv0WwgzXvDqkOB8kn4JjEj5zPZcrdyk/4ehZQt+ZHBH1/g5OJMW8tYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=K5MzBerYkJ9UubRAlyOakEY6rcp06T47J5RnAiyUs8M=;
	b=orASpUbC19IaTPnAqcU7MSQGUasr12+XEuonE0gkqXbQBJAAgFJ60k4QEEZXWbrw6x4l
	 Ral1ZoNaufw4n+2UVWb6Yzt5IeH50vBPzN99txIQx4R7oCaC0ZIxARIuYfg1BhY0ZaTm6
	 l9/ZaE2G/uE6ew/9puIV4UHrCm5FIKkB5BoG5Lw+0xedQjX12o3FX9RfFDKhUwmZVFTZX
	 xrqRbqdjuHORZezZPMkrxL5EUhxt1kN9PwYhwQjx6917s0fqQLuNSiGpY2uwhGGV5qi41
	 deriY9lvFzcbYJmzO/WP1dLtCQ6gJ4k6A1vwW7TksVcrn/tjzgTJomArKI+4un6BG7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lwZeF3Bx;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA96606A31D
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 18:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA96606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lwZeF3Bx
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso6695016eec.1
        for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 10:13:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272010; x=1797876810; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K5MzBerYkJ9UubRAlyOakEY6rcp06T47J5RnAiyUs8M=;
        b=lwZeF3Bx/KZoze7Z35sUSVMX7+4PKlblzW5IEdT709KcbZvIE93KeZF9DTs6k+fW/x
         SjwfHa++yQR5kcedVzkK/RJO5x38rIO56bqPLYafok09cfQLZPC2RSCwt4IbM2Cp5tNK
         yXcxOOk4S72kUKm3eg1kHfhHzuR3cs3tqGzMrF4rbL/LRjuqzhbPGVhqPad6emqBPfwx
         xXtfryaMdZFga1JFxUaLPJFf/9syZ4X74cqSekjfvG6BhzlaoluHe8hfo/LT8vpfCG5O
         OBlf/WmslgANMKRKngEXbFCXleI5eNwE1biE3/SnwWCYyzCDdRD85fhdYO7pgjgryM9q
         S0hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272010; x=1797876810;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K5MzBerYkJ9UubRAlyOakEY6rcp06T47J5RnAiyUs8M=;
        b=Rw+Xf/nk+seDsdH5/Zd3KmL0WO93hQkCY1cKWvSGY0fU4fwDe8hBnLhvcOtMWe/JYS
         ygLc5JKvuWpIJhZYb5QJO2AzZv8lZ3lNsN5/lUVtn73fJkCLae+wl2tSmrDnspk2ifYU
         c4Vm8+4skKzucDL0CrwUbhKTCJK32jGivpfM/aqeHVkeTMED1vEoAXOaTqdRzsKyzsBF
         rpD7gazbWjApLB7Uy20hSju6QUiwkGvczlvZQWIGr98G2DhqkKHzZ3XbsNPJMp5LcyBc
         hMdTKK/2DPndswDdrDHXSVNva/eGoWYoQ8TxRbb8iMzHdpcrvbjMjwk0E1x/oy/iU+40
         kPRg==
X-Forwarded-Encrypted: i=1; AL+hErHbBJETRqgPUgltpVDaGaY4YyZA/U1AxSRdzLqRBrqHLXr2+QhcTxSFkUN0DDSlUF8Cgoo0/iGbtkGK@vger.kernel.org
X-Gm-Message-State: APuU4Z/XipZZfojqpl8W/Td3K8ZVoGOAl8Q8nfZWWOirTeHA8e1rSZjD
	E65goPlhgGMCGm0VCDur8izkq6QO0dB4kyXqgeIhX36cxcdtIVam0ejJrdbZI4MHyJCtAJ03IOo
	rqWj1GEJ5/Q==
X-Received: from dybvz2.prod.google.com ([2002:a05:7301:7a02:b0:386:a06c:3241])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:fb8a:b0:387:4e5c:397d
 with SMTP id 5a478bee46e88-389f6315e6bmr9481902eec.11.1797272009533; Mon, 14
 Dec 2026 10:13:29 -0800 (PST)
Date: Mon, 14 Dec 2026 10:13:22 -0800
In-Reply-To: <20261214181323.531178-1-irogers@google.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214181323.531178-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181323.531178-2-irogers@google.com>
Subject: [PATCH 1/2] scsi: libfc: Stop subtracting sizeof(struct
 fc_fdmi_attr_entry) from FDMI length
From: Ian Rogers <irogers@google.com>
To: Hannes Reinecke <hare@suse.de>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Commit c5b483d5c1a2 ("scsi: libfc: Replace one-element arrays with
flexible-array members") converted both `struct fc_fdmi_attr_entry::value`
(`value[1]` -> `value[]`, shrinking `sizeof(struct fc_fdmi_attr_entry)`
from 5 to 4 bytes) and `struct fs_fdmi_attrs::attr` (`attr[1]` ->
`attr[]`, removing the pre-commit 5-byte `fc_fdmi_attr_entry` from
`sizeof(struct fc_fdmi_rhba)` and `sizeof(struct fc_fdmi_rpa)`).

However, four `len -= sizeof(struct fc_fdmi_attr_entry);` subtractions
in fc_lport_enter_ms() (fc_lport.c) and fc_ct_ms_fill() (fc_encode.h)
were left behind, subtracting the post-commit 4-byte entry size from the
already-exact struct sizes. As a result, every FDMI RHBA and RPA frame
is under-allocated by 4 bytes, and fc_ct_ms_fill() writes 4 bytes past
the end of the allocated frame payload.

Remove the four obsolete subtractions.

Fixes: c5b483d5c1a2 ("scsi: libfc: Replace one-element arrays with flexible-array members")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by GCC 15.2 (-Wstringop-overflow) on an x86_64 allyesconfig build;
Gemini helped audit the warning and draft the patch.

Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit harness
driving fc_lport_enter_ms() + fc_ct_ms_fill() across RHBA/RPA in FDMI v1
and v2 with 0xAA-poisoned skb tailroom: before the patch, all four cases
overwrote 4 bytes past skb->tail; after this series, zero bytes past
skb->tail are touched with zero KASAN/UBSAN errors.

 drivers/scsi/libfc/fc_encode.h | 2 --
 drivers/scsi/libfc/fc_lport.c  | 2 --
 2 files changed, 4 deletions(-)

diff --git a/drivers/scsi/libfc/fc_encode.h b/drivers/scsi/libfc/fc_encode.h
index e046091a549a..b87e15622b1e 100644
--- a/drivers/scsi/libfc/fc_encode.h
+++ b/drivers/scsi/libfc/fc_encode.h
@@ -200,7 +200,6 @@ static inline int fc_ct_ms_fill(struct fc_lport *lport,
 	case FC_FDMI_RHBA:
 		numattrs = 11;
 		len = sizeof(struct fc_fdmi_rhba);
-		len -= sizeof(struct fc_fdmi_attr_entry);
 		len += (numattrs * FC_FDMI_ATTR_ENTRY_HEADER_LEN);
 		len += FC_FDMI_HBA_ATTR_NODENAME_LEN;
 		len += FC_FDMI_HBA_ATTR_MANUFACTURER_LEN;
@@ -457,7 +456,6 @@ static inline int fc_ct_ms_fill(struct fc_lport *lport,
 	case FC_FDMI_RPA:
 		numattrs = 6;
 		len = sizeof(struct fc_fdmi_rpa);
-		len -= sizeof(struct fc_fdmi_attr_entry);
 		len += (numattrs * FC_FDMI_ATTR_ENTRY_HEADER_LEN);
 		len += FC_FDMI_PORT_ATTR_FC4TYPES_LEN;
 		len += FC_FDMI_PORT_ATTR_SUPPORTEDSPEED_LEN;
diff --git a/drivers/scsi/libfc/fc_lport.c b/drivers/scsi/libfc/fc_lport.c
index 32683ea6953c..9213105a050c 100644
--- a/drivers/scsi/libfc/fc_lport.c
+++ b/drivers/scsi/libfc/fc_lport.c
@@ -1463,7 +1463,6 @@ static void fc_lport_enter_ms(struct fc_lport *lport, enum fc_lport_state state)
 		/* Number of HBA Attributes */
 		numattrs = 11;
 		len = sizeof(struct fc_fdmi_rhba);
-		len -= sizeof(struct fc_fdmi_attr_entry);
 
 		len += FC_FDMI_HBA_ATTR_NODENAME_LEN;
 		len += FC_FDMI_HBA_ATTR_MANUFACTURER_LEN;
@@ -1498,7 +1497,6 @@ static void fc_lport_enter_ms(struct fc_lport *lport, enum fc_lport_state state)
 		/* Number of Port Attributes */
 		numattrs = 6;
 		len = sizeof(struct fc_fdmi_rpa);
-		len -= sizeof(struct fc_fdmi_attr_entry);
 		len += FC_FDMI_PORT_ATTR_FC4TYPES_LEN;
 		len += FC_FDMI_PORT_ATTR_SUPPORTEDSPEED_LEN;
 		len += FC_FDMI_PORT_ATTR_CURRENTPORTSPEED_LEN;
-- 
2.56.1.987.g2ec0ab4260-goog


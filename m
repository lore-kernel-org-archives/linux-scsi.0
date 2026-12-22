Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983211;
	b=yZgOKeMYDugsjkMq33kelpaPK3nL9JqewOWe/aOwyjAkGxEaxffbgDJZzHylmLZSHYGN
	 dL+S4OnPCR0mtUQT0CHlGwyL5AqKY4nQZFylp2e2I3A+0NdEimW7BswMGNMeAhIajZmIb
	 Gqlnrzkbcv5LgK281xs3y6qj2TL5YPHqKA4J+LXTXn5qv2+thIx9bVJ09LvMdxH17QjUu
	 94r1LntwufprMkwUyuo8WAnlkY2UCSfbUuQLU1HaurPyOZ9sc+Fwd5+uPO2h6QaVoffhs
	 cLnBEMCcGYSjtKOxuQgQsU0YDIQPUqNcyhQ7rRnDMKsDvO/WE3FrxZ2F7sfIrNcSeew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zXwCtMDKk8C7suLP1l1PqeKJcBQPXGHbzmt4exhbW5c=;
	b=Lhg1Dd/jrSHO195RJ6MPOpE66Q9DO992NRaynPAuAjh7gS8M8mQcCd4nx/6oDJJhYmQd
	 LVeM+LYPxXfC0ThAb0Ubbr9roeYqDQ/z0WBtDIWnT+XZ8KPHHgCw0aLnbCN+H4hcnOHEu
	 +xO+tTh+qXIAjuIcuz5XigHle8XQB9LLOe3ca1vxvGnti/ig52Yol6Mk7nTEvgxt1SvmK
	 AkcSETE2jp0X8y3AtlcPDR+Th4Mljf6Zb8c/k1vmQ/IsSp2iJ0czecpyXJPvZdW9BeOLU
	 PlknLM09WcYfuCaGmgmzwmM4u3SZ54fippDB7GoxYfyNnGTd6j6hMTm5HKNyIvpMghQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBuqGJRm;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EBE6606A33A
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 23:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EBE6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBuqGJRm
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38adaf3b69aso1404319eec.0
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 15:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983210; x=1798588010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zXwCtMDKk8C7suLP1l1PqeKJcBQPXGHbzmt4exhbW5c=;
        b=sBuqGJRmaLBQG4huGNfYU50C+reJcfMjA5z9scxs9iSDkUsN03Gw7+lUMlBzNqo7Lm
         MV0d/f3ip9FNTRymZI3Uggr+sX8OAP4v9mwiO0mv13NI1c75TfRBEb6KgdL6RW2ZIR1r
         Pur6VjFKCyjFT3fIf+YXhYP3/n7uvz8cIx6fUgU5IV5FRRxL6Ate/wbgRz2sH2uep+jH
         8IMUx8KH14HYC/gjP4DbDVb+LzmS1QNOzM/MGrMsvVcgIAAhXu71W/F0kW4omJsOyHL6
         KgCrvW+1OC/36J/S2WwTaunxFEyiT+X1eKSjlFYpwFTGv0jZle5sDaKiSMTKMmZlC6zH
         ru8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983210; x=1798588010;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zXwCtMDKk8C7suLP1l1PqeKJcBQPXGHbzmt4exhbW5c=;
        b=mHDltpaS3pBWNm9Ri7AB+UMAzDX4E+4tUSrN7Xebmz+ENGsDQb5ejIinK3KLyeNpdW
         MX8lr7NsKsiuVE9kvJd/yat02YpPq2L/NDmSRgduKo+UcazOOx2t4iokOFPObyL4Ppwj
         GRYXqU+o0DeogTYhNgsIY/vutr/G4WoN2yebAq/FbTaJSwORtWGJytHQni8N6unBQBjt
         AMiMtIkLd9gChQsRjtTB7/7kYRGfLtOWm337JDpMrmAWZ4Whpbg8GvTcSg1b7+QOSwD9
         vM/1aggPI7MLKpAy/2C8Ir07/KQOayprOs8L39Mctrnz9pNHnniUuEfK4PxzecMN6S9w
         2ImQ==
X-Forwarded-Encrypted: i=1; AL+hErEIYcXasuVycRV+X6vx2BVG8x2fyVK7fowV0bE2hXtSMcPpt3rV/WNXxY50OmHeu+rY6pMddSsuFG3w@vger.kernel.org
X-Gm-Message-State: AB4q+uH5q3F5YQ6OyLl/EP04V+VBXfXDcZjJbLQEfovOFcs7HjhPzLgx
	V+y/SUsGFAYI/6e65v5A9qUkuxOPcDwjRHvLWtLup/s6VXjhXz6plQVs
X-Gm-Gg: AZFdTZfAqfH1VCfgPBIk472zAIpI9J3kvI861DYEDGyplSp3wLY5ehM+Do5/oChPWPl
	pQf5H0Tqpsrq1+pL3Z+7ezYEZpDpnaD+P9IM2adswJGJwTkeZsRtl8vkTVfCvm9qCgWZDYSlTpP
	Dox21i4PHYO2zUiJ70Zjt+z0PjY3xCt/ufpvHMR2pujj+t3gqQyoLDgGmOtOPKk2ezgYK9rF9LX
	bogdFrH4zRmqK0iI8RjLFioKOPxch1yO8lDJ+ks0Syy7smVz1+gTuujk3ZOanUoBjkUY4IfHsoZ
	ItKw0JGiek2cBF0fSpji8Zkb+cMdtY/LC38/fIFA17n9bPS/4aD3Wx2T+P19sReYVei6N55Q29Q
	cA8RNR2y0V21xipfH3DBbZoHfVH21N/fJiptZWNLwB5eopiMIt89yxvNv7IYwULZGlfbRJ6nFIm
	NmZ5V3BLjeg4fmKGDszzKBVTcNLn0w2BZRyz+8BwL+zelkV51Q3H0RSZM/wGEa/pUgCq9xzJDeC
	pJRr1Ah6Ohzk7HlURS0D1bSGob/bR3hEqNOskTbFZ3DnAsIvuNpPpucDsBs6kFLO3qwVaNIjAuy
	Intilo+CDmc47IkRK3hsCOLfk28+Iyz4UN0kswDgxz6U0n8yPGbmFgyqMjBhSfC1bW4urrObS/q
	9k2tG+r2tTFop6E4HhA==
X-Received: by 2002:a05:7300:434b:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-38b277f529amr4942160eec.32.1797983210245;
        Tue, 22 Dec 2026 15:46:50 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm38428453eec.19.2026.12.22.15.46.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:49 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] scsi: target: core: Report INCORRECT AMOUNT OF DATA and SNACK REJECTED sense
Date: Tue, 22 Dec 2026 20:44:56 -0300
Message-ID: <d95fde30-51f1-495c-80ad-ccb1a13c63aa@gmail.com>
In-Reply-To: <4f331d3b-273a-4320-8b5f-6a9071298826@gmail.com>
References: <4f331d3b-273a-4320-8b5f-6a9071298826@gmail.com>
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

transport_generic_request_failure() sends a sense reason as is only if
it is listed in its switch statement. Any other reason takes the default
branch, which logs "Unknown transport error" and replaces it with
TCM_UNSUPPORTED_SCSI_OPCODE (ILLEGAL REQUEST, INVALID COMMAND OPERATION
CODE).

Two reasons that have an entry in sense_detail_table[] reach this
function without being in the switch:

- TCM_INCORRECT_AMOUNT_OF_DATA, returned by rd_execute_rw() when the
  data scatterlist is shorter than the transfer length (ABORTED COMMAND,
  ASC/ASCQ 0Ch/0Dh).
- TCM_SNACK_REJECTED, passed by tcm_qla2xxx when a Sequence
  Retransmission Request for a command waiting for data-out fails
  (ABORTED COMMAND, ASC/ASCQ 11h/13h).

In both cases the initiator is told that an opcode it has used before is
not supported, instead of an ABORTED COMMAND it can retry.

Add both reasons to the list of reasons that are sent as is.

Fixes: bbf344e54ed9 ("target_core_rd: break out unterminated loop during copy")
Fixes: c7bd85a7b9c5 ("scsi: qla2xxx: target: Add back SRR support")
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_transport.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 1d83388953..aa3c1a330c 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -2130,6 +2130,8 @@ void transport_generic_request_failure(struct se_cmd *cmd,
 	case TCM_ALUA_STATE_TRANSITION:
 	case TCM_ALUA_OFFLINE:
 	case TCM_INSUFFICIENT_REGISTRATION_RESOURCES:
+	case TCM_INCORRECT_AMOUNT_OF_DATA:
+	case TCM_SNACK_REJECTED:
 		break;
 	case TCM_OUT_OF_RESOURCES:
 		cmd->scsi_status = SAM_STAT_TASK_SET_FULL;
-- 
2.55.0


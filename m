Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245594;
	b=5EBTHS5c9ewkymgx3eVHYP0ICZrjUd8BuV1Big/Mnxw3lCAeDTTJdllo7zkN1dqvSunf
	 xuoKjxGaXOAEoJgwVbHfqXMCYfa6jLJIP2OpNU3hfieOGPtkZ1i53hqdfHhmABfZrwoCa
	 O0HtOfdOatwC7l05GJUTheJMG8Iun5P9TnN0Yoy3XFZyz1xo3BtmsSD+eh4ukuDOoEolz
	 nnHrCTI62LzJzZVWBKC3jLc+EzIDJ05xhBs+BjXLSsPveWWbgO89sVz/LXV3PugfHYokO
	 UeWxF7as6LFHRe8z8nCK99z6zP3odFR93NyhLcsYu174VsyPSWeXSXfqtdwrUowqVHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fe7x0yCwJBTldIyFevy5+IGBIHKm40NZs3Ha3RoagTY=;
	b=gKSMRNe03gErSqf6Y0ZConRjHfz7+dz88DQ9U+piY80ol3HL2FjJMx4IcS4IRtonTSIj
	 zoSdI2lgxS8LfhoBvZLi/xWedBmwM4IISzcKBuvwH0a2FmvQiGtKoFKfw16IT1XLwJCNh
	 eoQKx2GC461IBkd3r+uaD06ec5vfvIzSedKTH2kU8wb9GsqJiuPKohcAkRsQ0H1vmQJzC
	 9aBzWE4qGQE06J5uLoFEVP1ZmjKYRZrgNUe9d/FCSi4DqF6iIyH573nHQ0OSqxcGE5y4Q
	 wD52lH0v0ilbHCJCebJtbs3ih3mUleNhVSzAbI4OCqOUiEP3m8oxMSRgTgCHGplatPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2mYXzfa;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710A2606A321
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 710A2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2mYXzfa
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa42d64daso6202912eec.0
        for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 16:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245594; x=1798850394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fe7x0yCwJBTldIyFevy5+IGBIHKm40NZs3Ha3RoagTY=;
        b=H2mYXzfaQSueieczhP4UrgQmaaaCDr8P0eqZbTWJJsuYL57Myd+KZFZh7zQXRypIBu
         KvwDEgOqNP+BtQb6vbb1g+JHiPz9kAGdFU3Hwb7FdshbYVgaZLtxwvP8J9bfaNfo31Ks
         /VC1Dmy5CvA9uvodL00nvogfwYt0MvrOsIgBqOpDfykB41K8F0iave0wKEsRQcWADPT3
         LQZpkfPZepqvMStMvEk8w/R/b5KkYAhFcUcXPE+saFBOw/TkKTupU7JL+JwVUJ5H/rXN
         Zaz94dofAiGMVupztayxCP4l9r8uRsWpnopD+n1aLH7zjfCToKER64nLw0sFz4NlRI+Q
         iGFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245594; x=1798850394;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fe7x0yCwJBTldIyFevy5+IGBIHKm40NZs3Ha3RoagTY=;
        b=ANipoAJSVj6DR4Jmwz7hJbl1Srf3OLyK7j8g3NRyh+MnAt5T8cKI5T3hiFEjruxT6k
         gEvCzLrw3RgvS91O1XD79V5LtYu6aqGSti+S4UK0siC1BspDBeD16fVLW3+xqs9DGqUy
         eHmWbe6GuXXhhjFmQUgfLx6cdY64qJeOVqVuGwFIcH6Z3E3yOYhdXfeUo7lWSMHs1mGj
         arZrKnnSOduySuUYPy8GGPArfYZxzNd+oGerFftZdtKacpam8N0+J0iYK4ulZNH0QFB2
         Sod6K238q7lGS4Q3ksb+jfDjxH24rweJkx07Llk39YwexcVhVcxdebGzd6G6geEnppQx
         /ytA==
X-Forwarded-Encrypted: i=1; AL+hErHMS40p2bn1DFgKxfQy9L3eFgQZjiopC0MUFN9W/rRWcnB8S1WZOM2/GE/Y3/Jkr85O+ixN+vLbri2t@vger.kernel.org
X-Gm-Message-State: AB4q+uHzyMc9aR2qFqv1IV+UsgZGjWCYOT/6+YoFprwvWwwZ3i1nZDPA
	jut2+obwQZeZVz69sOQcWZ5aB5pHJCvzSVC07sj5Ex/tmUbkCJxAK9tu
X-Gm-Gg: AZFdTZcd2/Rb4dDZXmQMcJaT3caTE7w9FUJ/a0U79/8TnrWVyevae2BaWZW+4rSBQpu
	MW/odxQyuBQ3mRAsQq0GKIGMShraGtYuMn2ZtDZMqP3Ye/FxDqHxzKB0Mci95nCP/+IizjwAQ/b
	5loQJdA3ZZWMA67h6siZfFA2IQpq9YuF0Z1/E8IQ7bvqnxRw9bvaObW1XBSveCdpU/IvnV2ApnK
	JiZnlA3NSffCTh+fdNcuUyz+dtz09DmEYsUolupqf1cHRB72xwO6bXqxBoDEymNW/WgbNqKEWrn
	bsHcSwzDzfpaMoPZI8dFsJyU7wFyEwJVQiwyqgD2tvN255OMZ1OOTnaSl1Q3+d7WmYx24DJt1vI
	032/1ijtfcxFP5PItmjpZSIxf015efxroDlFM/jp0yqfIobRjVsd/4vU5ljqRkMI+b0wwmy5GFl
	3ALUptN3O1bBq8HYIhmlPihmmeuaqKpqHrtnl1pTIMfZJChnEjyt2nKcIWlVO8wzJjKLe/vFKVJ
	JFpIJFEgwRHLLl5YAUoPwXzmyhaOlu6ilNaBMIPA3QQtncDzdRDdWfhAWr4caYfrtshAMp3A0JU
	/DMGwDXnbo+m9ivDje8LFolOs3PTC7LCgVE4WFFyJ6NrIR0Os6eWiZtql80Ouo0jpy/IiMxnlK/
	mZMaMnOP+K53hR5MRwJL9HqTTxL8xmO02do8Nja4=
X-Received: by 2002:a05:7300:1888:b0:389:c27a:e550 with SMTP id 5a478bee46e88-38b27835666mr18659223eec.25.1798245593604;
        Fri, 25 Dec 2026 16:39:53 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm42152627eec.15.2026.12.25.16.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:39:53 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4 2/4] scsi: target: sbc: Reject UNMAP without a data-out buffer
Date: Fri, 25 Dec 2026 21:38:19 -0300
Message-ID: <495a9fc6-c06b-4c15-ad4c-05ba229126bf@gmail.com>
In-Reply-To: <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
References: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com> <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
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

UNMAP takes its parameter list from a data-out buffer, and
target_cmd_size_check() only rejects a wrong transfer length when the
fabric driver reports DMA_TO_DEVICE. An UNMAP with a non-zero PARAMETER
LIST LENGTH is accepted with any data direction:

- Sent with no buffer (DMA_NONE, e.g. iSCSI with an expected data
  transfer length of 0), it reaches sbc_execute_unmap() with a data
  length of zero and completes with GOOD without unmapping anything.
- Sent with a data-in buffer, the parameter list is parsed from that
  buffer. Core zeroes the data-in buffer of a non-data command before
  execution, and over tcm_loop such an UNMAP unmapped nothing, but pages
  that a fabric passes through (vhost-scsi) can be rewritten by their
  owner after that. The command also passes a Write Exclusive
  reservation as a read.

Reject such an UNMAP with INVALID FIELD IN COMMAND INFORMATION UNIT, as
commit 5024fac61bb1 ("scsi: target: core: Reject emulated data-in commands with a data-out buffer")
does for the opposite mismatch. Check while the CDB is parsed, before
core allocates or clears a data buffer for the command.

Sujal Tuladhar's "scsi: target: sbc: Reject WRITE SAME without a
data-out buffer" makes the same check for WRITE SAME:
https://lore.kernel.org/r/20261218120334.45074-2-sujaltuladhar1231@gmail.com

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_sbc.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index 48a9d98ab7..0cc04bc64a 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -1049,6 +1049,14 @@ sbc_parse_cdb(struct se_cmd *cmd, struct exec_cmd_ops *ops)
 			return TCM_UNSUPPORTED_SCSI_OPCODE;
 		}
 		size = get_unaligned_be16(&cdb[7]);
+		/*
+		 * A parameter list must come from the initiator.  Check before
+		 * core sets up or clears a data buffer for the command.
+		 */
+		if (size && cmd->data_direction != DMA_TO_DEVICE) {
+			pr_warn_ratelimited("UNMAP without a data-out buffer\n");
+			return TCM_INVALID_FIELD_IN_COMMAND_IU;
+		}
 		cmd->execute_cmd = sbc_execute_unmap;
 		break;
 	case WRITE_SAME_16:
-- 
2.55.0


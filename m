Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920267;
	b=lxJqNE1D8I4XJI1Khd2MF/f+35wpLfuCcH2MfI5w7ehDvcXjL9Q5Jwl4SQymAmxTQx9n
	 3Rm0E4adDJ0aB24g3gz//6KJCF82+DYjv1dXbyYUH4PFM+4zVW911oM9KxtJRTXHEE5ty
	 92lhVoEQTpVRe0svaK/wyFDj2elrW9/hssLWRc5IJk4H0ZwGbmZLKSMi7alopcTHC8u9z
	 KHnl6/F+NbtT7TcwhqPHJcuJnUMUBf/74BIUof3zEt5sshok0EeZQA36SxtWcAjr5y3Vg
	 j5Yl326s0UttjDSKbS4ma3oIX4H/AqX4214QKET3mPzJdZ5vboN2OSAMYqw2ijNl2Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=J3Px/Kwhqf0Rb4+1+2X2AeG43/AA0m6SndqDn30dS6s=;
	b=nuDEQgKtzEtD6zwHgQxXK51PsnnEVl1I8+5nkrrJHN4rdTJcl7mmrhCaH45cRkxLzzd8
	 7dpxGtyNwZaJXbplmsOVXLxv8c/MulVNJLudgPLkcGfTU1PxvrmI+4JAOa84gmJBFs1Bo
	 icX1y3O5nIZZRY2jbdwpGUNdVNAMkqJGwdcEu4mKFDyhhFvluqfNVK/jZ9W881yYfEaO+
	 /T19XDeo927MgVymUE+XCwjtXfp1O/n45GX1Stw5cbsZjIMQljAIXgnF3ws3VfzyE8Lb2
	 sPt+JxAhcCV1c1pDBRnwlZOVR/VCvnLm/Zihf+W0lo7UVGRS6+kw3MWhed1Cn7JVnVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlw4x3jL;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359CD606A333
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 06:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 359CD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlw4x3jL
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f776e574d7so1213905ad.2
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 22:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797920266; x=1798525066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J3Px/Kwhqf0Rb4+1+2X2AeG43/AA0m6SndqDn30dS6s=;
        b=jlw4x3jLr+eFE74kViL+IO08ZGrY4LEIWiO1vShLGHGAsF5mJX9dhPxe3mvdPf4DxW
         1RM/okgmq3T8vtGQKt7LR/G8HXRoTWHB6RNqQP7ntn/ocLoVDPE/vOXKl1NDJZJwe7fx
         1HU31ydWl5xuKeGyHuuBKF7Kukc0Ki8bJHe9+7BcD8g2hM4osD4MBKArSQwr79aTG+/O
         0O99QmHHF4hNAydpdq7JE/l7VU84wJZZoiaV/BShDDAWcBgBB3rfUj2K/gY7BDFIochX
         k18ZB5JNG4MX3WSxRTuAfmgRvUzC1AtrXF5AaDdfTC5KuJDLvgDGnWIViZ0GHrGWT/yA
         qZPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797920266; x=1798525066;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J3Px/Kwhqf0Rb4+1+2X2AeG43/AA0m6SndqDn30dS6s=;
        b=EEsBcym2KaazkQwxVlYHB2Fwm494hSqZqYSjdDswG+f2WZ0yKIb37+QwLPhH9QmQxU
         q16j0Lk9Z0eiuT0FnUtQGoTkuddHAwWFoelWeEyb9T6yxQNNJ/5urpgt481PYkIUkQZL
         eEcypx/G558rYevjEoME+AWu0jSQTXcSCcFC2JcctrNd+40ZAzK67rbmCf7S7RAaFJAZ
         nxd03QT8pWwJOOn2FxuFdIdqgWdZsAzFxMvDoRf5NVbsDu4X9S+Yi6bRAA2dZf2oQjy7
         2a8raUkbWtUQ1qXR2tpKb7RP9iPvooMC5w8KY6pOrNu7r6KohBgyCGi8K/iabIFLjZJj
         3/qA==
X-Forwarded-Encrypted: i=1; AL+hErGg1bjtgReV4rVW5V2im3roqPUyhRF8CJi7PE43CklGQyDEt6ufBbK9xThEepgQwjWNGnfqcLgG61Hx@vger.kernel.org
X-Gm-Message-State: AB4q+uELtZDJB+R+3nWE1JnlpP5/iZGZAwVIPjK7AACIfvfKgk1DtrPe
	bXubLFfriECrRsirIhxcSDPWmHOQBAGmpsGgjwLhsQK/OK6VYHFYYYY3
X-Gm-Gg: AZFdTZeRu7/InHRpmHp/ntayJGRlMN5BWb25TGXZeQXa7ZYDpPM3OWTn39iYdz4rM43
	YGIBPSVgIt1EB/JDXwrmpONu87heklEBxQ78SCD74ZIRuM74uNdrmZorqf8ZnkodOPQzc1E8swB
	wbIEZvfsahO2RaGf5Ar2IwPTtbFddvsQjIvgtnfu8iVUvuInBzYbX2dyPTTsvFlOkIqloDs+kJH
	sYDoTpv/yWeR53PQLE3ihHVg9wiVYzNhrU62jofnOhu+rpn/nuZht4yy6UmpEk8SEhtHpPARV10
	stZyHxg0f+OMXSzIaQMIj51+OiMHH/l9Tt9rD5K/C5xNosE6kUTKH77G0dL2c9y8Zl48d5U/6eH
	pRJse00RSCDmZf8b5e8QwKN0DVduWAKA8vvfgx7DO4yq0ft+ej03FOcucilxPq5r1N4JEHIuuyr
	2mJP+quEWADW2+DISmEfr03ufg6wIm84v0eMrxUndb9Gk05CgC98X2hcX2l93vYTb7tWCn2lumj
	l96cLeSc8RBOapUzIqvXMkNU2jIwq2ZtxvLP8EEbC9yiH9PFaDvCGmFr1x5CvVZibaBTO77eNgY
	4RROJvUb9I37xyTn95M1d7gRd86A1LLsNyrbZ5C+Fj4u3WPiFcF41DYmphUYDZfq3OXq29s07Hd
	oao9ABI+wy3UiSkvxew==
X-Received: by 2002:a17:902:c94d:b0:2f5:9f20:d408 with SMTP id d9443c01a7336-2f77157bd18mr9104225ad.0.1797920266447;
        Mon, 21 Dec 2026 22:17:46 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f752673088sm27778665ad.8.2026.12.21.22.17.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:17:46 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: sashiko-bot@kernel.org
Cc: Martin K. Petersen <mkp@kernel.org>, target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
Subject: Re: [PATCH v2 1/2] scsi: target: core: Check the I_T nexus registration for non-holders
Date: Tue, 22 Dec 2026 03:17:11 -0300
Message-ID: <54e24d4d-2f7d-4e57-9c86-bd5c1beffe1d@gmail.com>
In-Reply-To: <sashiko-outbox-274565@kernel.org>
References: <2d7f0a3b-b11b-4787-aea3-b4aabdc0f495@gmail.com>  <362d9b46-7a57-41e6-baf8-d281479beced@gmail.com>  <f3fbb96c-199b-4a99-b57e-200455fb0078@gmail.com> <sashiko-outbox-274565@kernel.org>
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

On the two points:

> - [Medium] scsi: target: hot-path lock and O(N) scan in
>   core_scsi3_nexus_registered()

- The normal emulated-PR path already takes dev_reservation_lock for
  every command, with or without a reservation. The new lookup takes
  registration_lock inside it only for a non-holder under an active
  reservation, and only in the access-check branches that read the
  registration. That nesting already exists in
  core_scsi3_emulate_pro_preempt() and in the previous isid_mismatch
  path.
- The walk does lengthen the hold time. In the two-registration VM
  test in the cover letter it cost about 50 ns per command in
  target_check_reservation(); the IOPS runs did not resolve a
  difference. That figure is for that setup only.
- Registration still decides opcode-specific cases under every type
  (MODE SENSE and SECURITY PROTOCOL IN under Exclusive Access, PR OUT
  actions), so any further skipping has to keep those. Making the
  registration list RCU-safe is a broader change than this fix.

> - [Low] scsi: target: binary ISID collision in
>   core_scsi3_nexus_registered()

- Both cases (an empty ISID in a format 01b TransportID against a
  session with ISID 000000000000, and upper or mixed case ISIDs in APTPL
  metadata) are listed in the cover letter. The lookup agrees there with
  the binary compare that already identifies the holder, but it can
  differ from the text compare in __core_scsi3_locate_pr_reg(), as the
  review says.
- An empty ISID does not encode the six-byte ISID a format 01b
  TransportID carries. Rejecting it in
  iscsi_parse_pr_out_transport_id() is a separate patch, which I am
  preparing.

I can respin to drop more lookups from the generic tail of the access
check if that is preferred.

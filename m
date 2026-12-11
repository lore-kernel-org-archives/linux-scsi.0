Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011779;
	b=axzuWqbHT9B1WQ2+kPQNSV7fnI6nCrxbrueAxZkL+CbQ2W7imzlhcOdFvqd6oY5XTdd5
	 g4LVz0c+TVyH6LJPm01glKCMKyad8iGFgnD2Ds6ytPCxbkYWE6ZA0dEfTJlULhUS8r0sE
	 /tQgR0zSEyCH0rHn8x1Lajo/RWpUUJqejPQFLs1hF1Q/SF/Sdd5L9wHcP010xQ2u2sSNF
	 M9UsLCN02Y7ttsY5nGLk0Lm5VIeOPWFcx5gt9vY+xrl14mNieSkcuhHyaTV6JNe85gDZo
	 yg2mInC4R3Z/5/rrWL7A8q9zrMHzKlBqyjWWNeQ3XtSoDas32gSdeM33kqBarmXFBqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=C5cR85nC0w18jstuIArmpo4981NX2aYKqo+kW/+SmkQ=;
	b=S3QMMxwNFmx99bVaZABn0Yb303leRfbM943IHBJG0DezWblP/KJKB3Ja81cxgR6oS5mX
	 g8jjV8p7wrvm6LjIkAmQx2D7BVu3aG/rj1EHD369F5ELZKapu4fQXrxjkdU6UFNjIBscg
	 Pm5CdEJxBLzO7vSeWCduGwh5HERiQWWpQpTUa4n9NMd8lB4IL3yQiUouFOD1M5CAn6+wn
	 3KZ8wgDv+g6tLFB0Q5aspJ7LWrZ+f7ooCxripxukwIJwqpYp/Mbfx0rbLtOA8s2/DZ7W2
	 dRtcxjsusih27Ghbbo670w3qtA1PX2JBYj+o/Ie85Cws0KWo7DzSFvOvwdXoPJoDsFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=tXHpKU1e;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98CF606A32E
	for <linux-scsi@vger.kernel.org>; Fri, 11 Dec 2026 17:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D98CF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=tXHpKU1e
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmHLp2XmKz1XMlXW;
	Fri, 11 Dec 2026 17:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797011775; x=1799603776; bh=C5cR85nC0w18jstuIArmpo49
	81NX2aYKqo+kW/+SmkQ=; b=tXHpKU1eVhtDsvPR8rdgP+NNqBIZ+Wt0BH2euu86
	1tEANBrXtfw9N/+9VYRmVXOhdcvLfzuni8iT4ylAr/2TkDvCMPGgOSaKwlIP4pwx
	S2wtU6306wH73rTbak4GP94ylRAOPJb2ioPwGIzyV+LpCIlAlTXUkFk5vl9H+7WV
	aebryTfT5Riqcjbf7b4/q5i4t+MNzCIx9rDb02jY3ikjRXE/o9OsilC5eq9tibWc
	lcEeUn4HbaMvZQLitQGQHv/24FpfajvoECkZz7pPuZPxdY96IP0OqOnucdZCCH6m
	dCzU0MK7pYNOm7auw7jFcn7IIE4DptPBSr22KsqoOcFEfg==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id M80IlU7XCiFr; Fri, 11 Dec 2026 17:56:15 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:84ef:7533:5981:7d5] (unknown [104.135.182.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmHLl5WnHz1XMlXT;
	Fri, 11 Dec 2026 17:56:15 +0000 (UTC)
Message-ID: <59964ba4-8bf8-4e2e-ab7d-c0ce78516d40@acm.org>
Date: Fri, 11 Dec 2026 09:56:14 -0800
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v13 00/15] Add S32N79RDB UFS support
To: Larisa Grigore <larisa.grigore@oss.nxp.com>
Cc: linux-scsi@vger.kernel.org, Frank Li <Frank.Li@nxp.com>
References: <20261211-b4-ufs-s32n7-v13-0-9c196a0a00a8@oss.nxp.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261211-b4-ufs-s32n7-v13-0-9c196a0a00a8@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/11/26 1:41 AM, Larisa Grigore wrote:
> This series adds support for the UFS host controller found on the NXP S32N79
> platform. The controller is based on the Synopsys DesignWare (DWC) UFS host
> architecture and requires S32N79-specific M-PHY initialization/calibration
> sequence. It is compliant with JESD-223D "Universal Flash Storage Host
> Controller Interface" v3.0, and supports up to HS-Gear 4 speed grade. It is
> compatible with UFS 2.1, 3.0 and 3.1 devices. The MIPI UniPro is compliant with
> "MIPI Alliance Specification for Unified Protocol", v1.8. The MIPI M-PHY is
> compliant to version 4.1.
I haven't received patches 10, 13, 14 and 15 in my mailbox. Anyway, here
is my feedback for these patches:

For patch 10/15:

 > Assisted-by: LLM

scripts/checkpatch.pl --strict fails on "Assisted-by: LLM" with:
   WARNING: Non-standard signature: Assisted-by:
   ERROR: Unrecognized email address: 'LLM'

 > +static int ufshcd_dwc_phy_rx_req(struct ufs_hba *hba, u32 lanes, u32 
rx_req)
 > +{
 > +	u32 reg, lane;
 > +	int ret, ack;
 > +
 > +	for (lane = 0; lane < lanes; lane++) {
 > +		ret = ufshcd_dwc_phy_reg_read(hba, RX_OVRD_IN_1(lane), &reg);
 > +		if (ret)
 > +			return ret;

ufshcd_dwc_phy_rx_ack() translates positive UIC result codes
from ufshcd_dwc_phy_reg_read() to -EIO, whereas the direct calls to
ufshcd_dwc_phy_reg_read() and ufshcd_dwc_phy_reg_write() here and in
ufshcd_dwc_phy_rx_ratesel() propagate positive UIC result codes as-is.
If ufshcd_dwc_phy_reg_read() and ufshcd_dwc_phy_reg_write() normalize
positive values to -EIO in patch 6, then ufshcd_dwc_phy_rx_ack() can
simply return ret, and ufshcd_dwc_phy_rx_ratesel() will consistently
return negative errnos.

For patch 11/15, 12/15 and 14/15: please remove the Assisted-by tag.

For patch 12/15:

When UFSHCD_PLTFRM_FIXED_RATE_CLKS is set, `sz <= 0` also matches
`0`, `-ENODATA`, or `-EOVERFLOW` (an empty or malformed `freq-table-hz`
property), not just `-EINVAL` (property absent). Should fixed-rate fallback
only trigger when `sz == -EINVAL`, so invalid `freq-table-hz` properties
still fall into the error / warning path?

In patch 14/15: please include <linux/array_size.h>, <linux/container_of.h>,
<linux/err.h>, <linux/io.h>, <linux/mod_devicetable.h>,
<linux/property.h>, <linux/string.h>, <ufs/ufshcd.h>, <ufs/unipro.h>
instead of <linux/kernel.h>.

Thanks,

Bart.

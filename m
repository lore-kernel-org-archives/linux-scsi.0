Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741889;
	b=icxdNcgSTxXrJ8AwiU0PFjQB3WwUAgdvwpVwwzMyMat+/MPGeo4PCm8PkwbzzlDh+M5c
	 OdaNbXZIjtN1F4terqIHaCqlf78Q7bSOPQGYIannvpzUnTZhdQ/ek7s5ILPG/MfH6BmPM
	 UEpqW4BeaA15abzfFCln/HTVSg7GEjnRuKvCjoLU7U/yL9nyY+C5TQd24vQ/Z46hwc1Tj
	 LzDT3NKtZ9IUxI04W1MTt+O72vPTJpThB5JfpORhJSiTSHdQTpZqde79BpCIIeMTq4Hq+
	 I70Qt5IveyLccl6NbsMTk6tw8h4Vj83Z9UG/fz8v8PQLxL56wb27eppxe4bDPCGFsSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RXjAyl+rknj8U6eBqBYFDK/IYG6qMc/35SxaoLKJ/aA=;
	b=pJc5L8QAcplujk79KzLBF3Dlmt7dQ4ZnybXPmPwSk3fQvdez3DVWX0ogg7KCduyqCcZK
	 /hfT1K9LrBY1dyFlFzcPgoir6nsPBPpogFEOvPV3Ehjqz/toxoy5TcYOVarrUCu+u87Vv
	 /6wkS3zegW7qJ2Jg6XBD4A08oVqNXnK9J+YfQoP1GEBxckHuZOVyvna74FXBBCddHc/jO
	 ZC3APdrI2pUh20fPP7q3JxmENa2ZC0tt5JCuKREAtXsISEF3ezCM3W0seQDtO52F+cM9w
	 xkHNC9BGZr0/aEwWgbogxI9NKSCc/jtXaA6ZLJZ40KPzzwTN6SaB6FdKqXkZ3D/rjEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=AP4MYpEa;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F09606A32D;
	Tue,  8 Dec 2026 14:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93F09606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=AP4MYpEa
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jkMXV3Y8nz1XMYJV;
	Tue,  8 Dec 2026 14:58:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796741877; x=1799333878; bh=RXjAyl+rknj8U6eBqBYFDK/I
	YG6qMc/35SxaoLKJ/aA=; b=AP4MYpEaCPr/b82cwHfUBj298ThXJS43/ubGY8Sg
	2vfWSUSIZP7l9w8rmEJuyTXVNoJACyDzVc4cQ6wOLddn+3AIrXolsnGNb1MgVA5i
	+mNkFJp8HsGPZSkHAmTDp/Y14YIUCGoAc3Crj05vFAbFQgBonfDBC2iRDWXeM/Ea
	k1xB+z+d/V3VYNXBlu+TmsPs15Xlfu9H41h0PX6s8HsbfcC1AN9G7S9Qa90hS87i
	fEgbrWltSlqTSDrc1Aa1N1WD+NyslVZgBlm/R/ynToo99p1jxpnyNKiNiiCqBihV
	2Z991AoUhwEBV/dRpWuHi8ajieMQC9lx68Z9vDlw6ME1PA==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id YcR4p3MWqnnT; Tue,  8 Dec 2026 14:57:57 +0000 (UTC)
Received: from [192.168.0.215] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jkMXN6tXpz1XLwXP;
	Tue,  8 Dec 2026 14:57:56 +0000 (UTC)
Message-ID: <33aa4195-4b10-4c1f-949e-4b2041940618@acm.org>
Date: Tue, 8 Dec 2026 06:57:53 -0800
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
Subject: Re: [PATCH v4 1/2] scsi: ufs: core: Support "ref" clock name
To: Ajay Neeli <ajay.neeli@amd.com>, mkp@kernel.org,
 James.Bottomley@HansenPartnership.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org
Cc: alim.akhtar@samsung.com, beanhuo@micron.com, stanleyjhu@google.com,
 peter.wang@mediatek.com, can.guo@oss.qualcomm.com,
 sai.krishna.potthuri@amd.com, linux-scsi@vger.kernel.org,
 devicetree@vger.kernel.org, git@amd.com, michal.simek@amd.com,
 srinivas.goud@amd.com, radhey.shyam.pandey@amd.com
References: <20261208092123.740245-1-ajay.neeli@amd.com>
 <20261208092123.740245-2-ajay.neeli@amd.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261208092123.740245-2-ajay.neeli@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Tue, 8 Dec 2026 14:51:22 +0530, Ajay Neeli wrote:
 > Allow "ref" to identify the device reference clock in both the
 > freq-table-hz and operating-points-v2 paths, and when determining the
 > device reference clock frequency. Add a helper for this check and retain
 > support for "ref_clk" for existing devicetree bindings.

Please also update section 5 ("UFS Reference Clock Frequency
configuration") of Documentation/scsi/ufs.rst, which currently only
mentions "ref_clk".

 > diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
 > index ee643830a57a..fcc65e30cfc7 100644
 > --- a/drivers/ufs/core/ufshcd.c
 > +++ b/drivers/ufs/core/ufshcd.c
 > @@ -9992,11 +9992,11 @@ static int ufshcd_init_clocks(struct ufs_hba 
*hba)
 >  		}
 >
 >  		/*
 > -		 * Parse device ref clk freq as per device tree "ref_clk".
 > +		 * Parse device ref clk freq as per device tree "ref" or "ref_clk".
 >  		 * Default dev_ref_clk_freq is set to REF_CLK_FREQ_INVAL
 >  		 * in ufshcd_alloc_host().
 >  		 */
 > -		if (!strcmp(clki->name, "ref_clk"))
 > +		if (ufshcd_is_ref_clk_name(clki->name))
 >  			ufshcd_parse_dev_ref_clk_freq(hba, clki->clk);
 >
 >  		if (clki->max_freq) {

While looking at this: ufshcd_parse_dev_ref_clk_freq() calls
clk_get_rate() before clk_set_rate(clki->clk, clki->max_freq) (and
before ufshcd_opp_set_rate() in the OPP path). This is pre-existing,
but if a platform relies on freq-table-hz (such as the
<26000000 26000000> entry in patch 2/2) or operating-points-v2 to set
the reference clock rate, ufshcd_parse_dev_ref_clk_freq() will read the
unconfigured rate instead of the configured one.

Should ufshcd_parse_dev_ref_clk_freq() be called after clk_set_rate()
(and after ufshcd_opp_set_rate() when using OPP), or is ufs_ref_clk on
Versal2 already a fixed or pre-configured 26 MHz clock?

Thanks,

Bart.

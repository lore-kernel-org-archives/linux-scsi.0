Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524361;
	b=zlAbkacgDwbuIzb17FiZmYCp31afAplfdJ6P5h77LKj+m75M6xMnk+989ZlAd7TxTJUP
	 3h8wYZrNT2AxvPzUhUA1xcnXOGXtyh4ICabSr9KF+LviJNInxmizNOT85anSzLZwcbvj0
	 L1nO9zuBuyGHSZPQJ4BNZOBGoV5iBERA73468Rj/xui2Ou3FWqMCWlBz0Ogm4M3J4bO4N
	 S4pegodh7OmQypZt99a2v/h7R/Q5t2OZHh4syr1M6drEy8X6y5ynNK+C4nYSVAte01JN1
	 flQSa1xGkm3G4Sl/nxDKJu7HWMk8hlP3uU25XHh6Dm7DCRff56QZ5cOw1nX597ThIEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KqYGaJ2MOgEAfByHfFLUc3GPyFZMXHZjR5RwmNnMnf4=;
	b=mvN7c67qiP6jgYmIgVjAE3+ij92HW58Vu15FJ2xSTRCYjDJVEuNpV69LJTOn2BI7J7yo
	 o1CQmpvdQPn41yLuGZfW0lqQUgusrBJcH0W3rnXtrz41S+jQthh3rPI8YqgpscKvf+qWa
	 kb8mXGEonOnN35gR1DFrnoD+Ugu4hn1sxWg5ueksSOq1BbrBIjkycI7KmB0CvaWn9RUKY
	 sKyDXIP5GPBTF9sV2G30thEhr/VXaYZbeEQf5uVhkV7sd0xpdFCz41wFECVoaBEhmDrN/
	 sZEh0eGjux43JJvoni+5ABprTA9AfqDBvc+rnME/psv6rIhTwXRP2btycyfQuTwVFKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=hvIbfvkZ;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CECE3606A31D;
	Thu, 17 Dec 2026 16:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CECE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=hvIbfvkZ
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jqww82WbyzlfhPm;
	Thu, 17 Dec 2026 16:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797524356; x=1800116357; bh=KqYGaJ2MOgEAfByHfFLUc3GP
	yFZMXHZjR5RwmNnMnf4=; b=hvIbfvkZ32RalqlThClgvr8XZHwcq/bKmvFWegpS
	N8mquiCNuTxqr6DHE+E+Pl8XrHKRhLeptaB7EvO9OmDOqlXfjwDfhlRZMRZwnAz6
	MiHDc8EDUTarfC9PtUPXZqixSl3dEsVRZAtk0boAhu403O6PRp5nx5xZO8eaATE2
	k/j8ASCyMfZn8zvSnSDS2B2VrtcT7SB76yn2sfN0iKbFowW2UgN19VTdbbBsxJqE
	pyDPhu/75ro+q6BZ0++sSYrzUWvwyNJT3XSlhvsS19yr+oUkQoIStbdNTQqwwiRb
	SxDuYRkShoygkZ80wwP7sQlukByuvrcgukAhR2lAKPV/Rw==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id E50cGMSZvaTy; Thu, 17 Dec 2026 16:19:16 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:1926:44f4:594:6e36] (unknown [104.135.182.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jqww4162Fzlfq9x;
	Thu, 17 Dec 2026 16:19:16 +0000 (UTC)
Message-ID: <a9acc3ae-0982-4106-98b2-3c54800b653b@acm.org>
Date: Thu, 17 Dec 2026 08:19:15 -0800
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
Subject: Re: [PATCH 5/5] scsi: ufs: core: Fix PM recovery after failed runtime
 resume
To: Po-Wen Kao <powenkao@google.com>, linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>,
 Randall Huang <huangrandall@google.com>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
 Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, stable@vger.kernel.org,
 Peter Wang <peter.wang@mediatek.com>, Can Guo <can.guo@oss.qualcomm.com>,
 John Garry <john.garry@linux.dev>, Hyeoncheol Jeong
 <hyenc.jeong@samsung.com>, Praveen Talari <praveen.talari@oss.qualcomm.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 open list <linux-kernel@vger.kernel.org>
References: <cover.1797408126.git.powenkao@google.com>
 <ab594db50c69d7c66cda68d35c026b8c289bac6a.1797408126.git.powenkao@google.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <ab594db50c69d7c66cda68d35c026b8c289bac6a.1797408126.git.powenkao@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 12:47 AM, Brian Kao wrote:
 > Fix this by:

One change per patch please. This mixes four distinct changes that can
be separated cleanly:
1. Setting hba->shutting_down (and stopping eh_work) in ufshcd_remove().
2. Disabling/re-enabling W-LUN runtime PM in
    ufshcd_err_handling_prepare() and ufshcd_err_handling_unprepare().
3. Activating suspended hba->dev, W-LUN, and the W-LUN request_queue in
    ufshcd_recover_pm_error().
4. Fast-failing retries and scheduling fatal EH in __ufshcd_wl_resume().

 > - Returning -EIO immediately in __ufshcd_wl_resume() while fatal EH is
 >   scheduled so retries cannot mask the failure (this also intentionally
 >   aborts system suspend in ufshcd_suspend_prepare()).

That does not hold when ufshcd_rpm_ok_for_spm(hba) returns
true (e.g. rpm_lvl == spm_lvl), since __ufshcd_suspend_prepare() skips
ufshcd_rpm_resume(), or while EH holds W-LUN runtime PM disabled, since
ufshcd_rpm_resume() returns -EACCES and __ufshcd_suspend_prepare()
ignores -EACCES.

Thanks,

Bart.

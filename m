Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987809;
	b=GrJPPqgCGKzQarfxmEkmAF1rFgoAQT6S0EM5V9wzvOZORzNDVu2gBhublQdrkQ7JoYjS
	 Ot/yO69fD0D20PDdyXh7/SJdoBL0OIQFrtnR7T/Wx/B8DpamgkcZ5J2xp3akYyaOn2wOa
	 4PWcTgoxPdCVwvzxb9OX+IS8etMOj9XT9QrWOQ96ayORzJaR3WG1v7RdmAGivPIuwO08K
	 x7T1zJrZUoCi27ghxOHrg5IQplOWkM8YrwIncsBnRBycLd6CWFLbU54t7oeKP55hnQmXy
	 Cy0IOz8D8ixAEOqXrjYMVBdqnIS1Q/EGzpKc0iOT3m2S56Q1j9h8CLgfxvdsZzENoKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uxEoZOfqUjdifB0mW0lxTKyke+RiFTIOqUUR6G4r8uU=;
	b=rRsc9wO16fJ39FzpKEbdzz3uaQt6Rkzg4qPMNFe8wBLuXYZKPEyBn7V88rh3ROTA5vEy
	 JDUPy2G9zqCsEp+B+xW6sWu+c902gs+S6oiA0zPCHhiITXFAm+vlThh3BlSMEqqHk2pNr
	 rLdgIEakfMsGnFDBmH5w2J3uw9x5nFXgiZkLqeqbh3IuFVXOrxPeoeDwcr7cCtb7mmRKl
	 Jke94qZCd0G3f6rHqAWfwLLQq0shfzF5ACCKsvyPa3Pi7kbt+EJ0TnDgRiC11ZkTnLhoy
	 2Q4UiApRW8YhuCq1dpi0Ng+KU1oh/zGOyY/VMSkW45kj9Ka5U55KM8RLaQh0zLqf53Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=sL0p1Mia;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A74E606A31C
	for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 21:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A74E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=sL0p1Mia
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jd0g44JDvz1XM5kD;
	Sun, 29 Nov 2026 21:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1795987807; x=1798579808; bh=uxEoZOfqUjdifB0mW0lxTKyk
	e+RiFTIOqUUR6G4r8uU=; b=sL0p1Mia1ABVzmaX8ATvCpuRxjCWoSp9Y52nV4n0
	IP2hGQbvJBd2eKDx0J0CpJmeawpXdFWB90z6TD0KYKRaHQEzbACs4hCLz2opsffj
	VvsYcgb/6gTT+u7h1j+Z/RZW2EQZ9z3SzsX1LLE//mdR/pvsqCMt2VqCP0PsO2pL
	sHocmuwrhZtsgCUKjKv3OtKbyvn7SP/U0HN0bqYO4JF8bJGeN6Yrq+JRq6zTS0ZZ
	H/gyXLjceexKxxOgGA/NHc9wPUdqaHTH5iu2/W44c0LCTvPEDCkaAMcQeSl7duS7
	diZ3zUznpFriZ4gHqNo/PSv4C0SdMavZoDqlBLWjo2J4uA==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id fKvmbQyKk6yW; Sun, 29 Nov 2026 21:30:07 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jd0g26s9fz1XM4Tn;
	Sun, 29 Nov 2026 21:30:06 +0000 (UTC)
Message-ID: <be338d88-3e9a-4019-b4ae-193ab36868c3@acm.org>
Date: Sun, 29 Nov 2026 13:30:06 -0800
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
Subject: Re: [PATCH v3] scsi: core: Clear cmd->flags for terminal queuing
 error
To: John Garry <john.garry@linux.dev>, James.Bottomley@HansenPartnership.com,
 mkp@kernel.org
Cc: linux-scsi@vger.kernel.org
References: <20261129185549.98746-1-john.garry@linux.dev>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261129185549.98746-1-john.garry@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/29/26 10:55 AM, John Garry wrote:
> Fixes: 64104f703212f ("scsi: Call scsi_initialize_rq() for filesystem requests")
This patch relies on scsi_cleanup_rq() clearing cmd->flags, which was
added in commit 54bebe46871d ("scsi: core: Clear flags for scsi_cmnd
that did not complete"). Because 54bebe46871d cites Fixes: 4abafdc4360d
(v5.16), it was backported to 6.1+ stable trees but not to 5.15.y. If
this patch is backported to 5.15.y without 54bebe46871d, it will apply
without clearing cmd->flags.

Please add a Cc: stable@vger.kernel.org tag noting either # 6.1+ or the
prerequisite commit 54bebe46871d if 5.15 is still targeted.

Thanks,

Bart.

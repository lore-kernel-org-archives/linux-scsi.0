Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305612;
	b=YkypmAUyhYiVLE2UxgXI8TlbjZZ98dY4O/3xFWY1zl3yxMKST+zWfvxcy7vtuNAD6hd2
	 rn5rrzsAcfqaJsmBrGhAM0r3maluDG1atrk0pWE4RGdGRIp2NPHrsNnAYBWp6jVn3uq03
	 C9wghjXCQDxzBQ+DfVmt/WDeBUIdC1dfk/6870oRevdgvYLEM3bj7plSDpuDKB/Qjppz2
	 CHmNzKflZaXITVHfIyn3roCV7bpQGIQqiyS/n4UIabbNjtEtVr4VRe2sBDrwtfsSVaf9L
	 ugRmNktTCDJAVy9sWdOFx51YmpHfaRPAWvWKCQa96MWsEuYhibHaJLIh77Wt5I+YCOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305612;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=lXAdxCvQ0jqMdURLgHGBT2lAyIELCaUSlyxkCO93oYA=;
	b=pndOVuDFtBPRydUm5Qycxkn7igbusxIrqFYu4moo34gMYuDPU1Poq2MG2cTGQP0JsV8n
	 LtYNHOOZwpC6++cLjpY6/UPbSOm7B0a3A78uws4osekuhRzTlQEGfkn405YHs83wi72FE
	 XXJZDQ13096TBI5KKB9MepJrKWo4TZaiV8Cg7FcITehjfQaR3YgnFymGZuFC/fkdQlDpp
	 kZhT54cXdwf5ulIJUIyCPAHE9c77vXQ1YYO+HtIM9BqHZ9AgIqkbPiZlB+yo9RRhYNljb
	 oBl0reXvhH4Zq+Y+vZFBDlf/8O3a1RA0niXit50rhOYddKjFJAaRnf2iCM6TjYr8ftQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qqg9oQKK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B9A606A321;
	Tue, 15 Dec 2026 03:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qqg9oQKK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDCBB1F00936;
	Tue, 15 Dec 2026 03:33:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797305612;
	bh=lXAdxCvQ0jqMdURLgHGBT2lAyIELCaUSlyxkCO93oYA=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=Qqg9oQKKweaIHWEu8+6lebewbBUMwlxDLKBxKp63u3AvyhJtFw94ZBMz7SU643X2a
	 MM796+cDQOYPNaDfsYFZ9znzQMxwm07vttgNS6zDOZOvo1md7cwqudjNG+3NrGQd5t
	 l+V2Z0Lm5R1CRdB9uHdJJ1GA9o6X7oemwzFQz6tNJis/6RqpkbvlayGkvONd/CLLAm
	 KSaoTTOkD9sfsc6Tb3qPM7ImIeYooI39JN7/junI7ZDVGVMIBCNC5aqjiAABqDf6uM
	 GTMN+SK91HDy1OZ7tuQVnJPGfn29yeBte1/X5ODceAWoAax/4UTEbHCyqoudz8Ua7d
	 FrzndtVbcELtw==
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: Bart Van Assche <bvanassche@acm.org>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K. Petersen"
 <mkp@kernel.org>,  linux-scsi@vger.kernel.org,  Ming Lei
 <tom.leiming@gmail.com>,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org,  Bin Yu <byu@xidian.edu.cn>,  Cheng Wen
 <wencheng@xidian.edu.cn>,  XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: Re: [PATCH v2] scsi: core: Free the tag set after unregistering
 shost_dev
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261204021549.30623-1-23159100078@stu.xidian.edu.cn>
Message-ID: <yq1o6an5ibi.fsf@mail.kernel.org>
References: <20261202120443.15341-1-23159100078@stu.xidian.edu.cn>
	<b47251c7-dcc1-41c4-81b0-db03f5e2fcc1@acm.org>
	<20261203024144.22289-1-23159100078@stu.xidian.edu.cn>
	<9388782a-ac9b-48ab-ae76-095e4cb888cc@acm.org>
	<20261204021549.30623-1-23159100078@stu.xidian.edu.cn>
Date: Mon, 14 Dec 2026 22:33:31 -0500
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


Shuo,

> scsi_remove_host() can free the tag set while host_busy is still
> readable through sysfs. show_host_busy() walks the tag set and can
> access the tag pointer array concurrently with its release.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen

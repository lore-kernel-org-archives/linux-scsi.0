Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610098;
	b=PnNXxbx53zykZD0bgWWUt8w0ipzpg4+631wve+K9KaKbAX3Aj/DTuxSsX7DWbtrb9RdV
	 31AxozoGAMp+no0eWDPa+PhJs6Ry7zcnYBvdfxsPLmHInFylNCSXjV3fLTeTw3ULhvK4X
	 Pron0B55Tj/RXKjF2HPrnyrIAEOgI9KZBcLQ+6pSsGqSr1kVoOfyD4jub7DiUSMn9Wbay
	 6EqVIMZbNeNIFkL8f3KgBjfuGo7YWupubR+wjQCL8K9kbQxSjThx0JecnmP6IBiRQ5jvQ
	 hKau4b/vWsZ89M16LrE+a+s+cUJbWsyN0QDRjCpQU+lU5z3RugM2hb+blfp5jTs8e0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=vlILp8nI/0UAOwGXaEzM/N9jmdig4UOyBCELVYEnK3o=;
	b=E+SiNR4W8oD5PC9XWwssnFfLJkulgn2mt6BvYJsn786RUHyaE7uLMIYKmDxliAVdIu1Z
	 fJXobtSMxe3VHOlbGd6LXtC0oNk2BjVH0VraWt1J1XHvWAen08FsPsd8n9pp9D1B+pXme
	 AeY344Vis0jj98OI+chzMEk11vRTU0yFjXIuxJ6DWeun4fF2OZNTgxro7MFUtOIMSumRf
	 KpE+MLA03vVq9zXmfjl5jrDJ3CMHlN1YQBAwAyyjJxYT5pHS59h70wwxv7RdzBU88WqoN
	 Tj14M5P/hHh3tko21XQI4mcpOUz54mvIK8oRv+g/UdTxDdA7gCmTQGj5cuBD4XaXwVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gRrE2pOL;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFE2606A6BB
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 02:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AFE2606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gRrE2pOL
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b6fc6923f7so13813857b3.3
        for <linux-scsi@vger.kernel.org>; Sun, 06 Dec 2026 18:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796610097; x=1797214897; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vlILp8nI/0UAOwGXaEzM/N9jmdig4UOyBCELVYEnK3o=;
        b=gRrE2pOLhF/PsdPk7staGZLa2AF2tivVO8hx5eW8AKviw5l3sn9Oxkm9LAKwWAL044
         S8eM/OiJgJplwfYS1pSQhLfbJjiWWlrWee2PhrPTyUv1f0GnWTwcLwXlmVvWnnbn4R6J
         OW63mGSoKPF2DzmhXnDzg4yFBOqhRYdkXWx0I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610097; x=1797214897;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vlILp8nI/0UAOwGXaEzM/N9jmdig4UOyBCELVYEnK3o=;
        b=d4uUypdDFJ9GjGlN8gNtS1xffRdIfzDushgNxWyrqwqvZy0ggnhjJge3VY0RxiGuES
         JVo8ReGXm4Xs0D4asVjill13/htBfZx/2mx5lnpmAOCQtUQAo73x1G/QZW+jBL4Ktwc2
         CDaLE0/C95kzzfElGQpPmnHMa/pNi+wHiwkj9IEQwGMr4EUoRFiLHlGCj/xEdSFqj7d2
         6plRPE5uZdichSlNmSW0TQjcuHR+SciVuHvRetg2fPmu2wPS6KUgzziUC1Y77/5eHyC0
         kbL+u/qiXV3x30CbhNz/vIuIYVTcU6P1SHQ+tA/OYfNrghMcSXG3D/+ihwdn2vmVnM/a
         Nmzw==
X-Forwarded-Encrypted: i=1; AL+hErHQivxP+oAO/5D2hnDLagxxV47wuCNE0Ab6gEBip6fUYkZLT8v3+8nkK0wTJi2eCRx9V82LiWQmDz4X@vger.kernel.org
X-Gm-Message-State: AB4q+uHHXU7Yy9wDOM19MTIHmFgd2pxOzEB2Lno64FYV52LqiN3Gk4Dw
	vUQ7p5FyVirZkn8ZUImBQWZgVusgf5w5afct1yViYiqxkR3DePMv23WyYjB+L2Ovm9I=
X-Gm-Gg: AZFdTZetPJcdyGysFGDHM4QwbKhJINuF3uMp3rB78651UG/WX5NqcP5D/YmtxJBeeTt
	6xYEcKzbVmfKbRqdVnOB+/z9LAqZpsI7OiPdTLAPRI7UCcIIjPPEGH6GbNArvhmmT6aGApDlPjn
	0fxjNJnBmUo1cf/RcqoJsr6uMc7YVftzzVL/FKug8qyGCdIRH0z/UgR6BDkOoUrhyEowvprnP57
	+q2UGQCYdwxBigIMbUspPjPe+Ey919JN+yEZOG1fT2vu5AltBW4Q1mVClAVts7xz9KNmEGHmTO3
	70tqqpboYkayhOJHTfNSptsiCeq3xtbUGZgO/O7yVVg0ffIZlQx738Fku+1Oar/ixrJGxE7WNjm
	JpvlTIVy2SZ4xK6O2axW6JgiZ+jBccdYpAJCvl2nJUo9AAxblFZRE4hKvqgirkWucsjHxOXYUbH
	X/pyHcNLU6wCgdwYN7RGQF/8QfJdsOkyZ8sFYteIuXgtoSkmMPM3VdFZw7z09RzrKrM1k5YbE9e
	QxZ+OCem11oX6esdLOute7MRkKzCo78AbpOSCUt+BHKVfwR3l11FY3BdvUi/AyXWziatjEDJYzR
	0n/BplgHh0REailRYUdpsYzYzPYFu5wLHDtoIJkXMJ5VTTt1ied6f03XBnBqJEZ+iv58alTdt9L
	x11j8oFz/lPwoyoORNV1/2DCqS4OK6Do/wOOkgxrcDrNe9wXmWqp73PAruGkLjnaCC4vveX4fx7
	4C4tFfUtAyzi+DTRYK6gIcn46LVXyhZr7nmWGjxU9d6QzGeA4ofl4apZ0MnjHryVmx+3D0sCant
	QiHsB7WuKoZhpdYuzEVDiA=
X-Received: by 2002:a05:690c:3391:b0:8b3:3854:c294 with SMTP id 00721157ae682-8b660d92094mr40865097b3.46.1796610097496;
        Sun, 06 Dec 2026 18:21:37 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66042fb79sm39748607b3.4.2026.12.06.18.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:21:36 -0800 (PST)
Date: Sun, 06 Dec 2026 18:21:34 -0800
From: Chris Down <chris@chrisdown.name>
To: Christoph Hellwig <hch@lst.de>
Cc: "Martin K. Petersen" <mkp@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com, sashiko-bot@kernel.org,
	Bart Van Assche <bvanassche@acm.org>
Subject: Re: [PATCH v3 2/5] scsi: sd: Fix data corruption in WRITE SAME(10)
	write zeroes
In-Reply-To: <20261130091746.GB12202@lst.de>
References: <cover.1795967558.git.chris@chrisdown.name>
	<acdcf31694b29dd80fc9f10a2509121ece0b37de.1795967558.git.chris@chrisdown.name>
	<20261130091746.GB12202@lst.de>
Message-ID: <axYYLg2nHGMFwOaQ@chrisdown.name>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Christoph,

Christoph Hellwig writes:
>I find the subject a bit odd.  Something like:
>
>sd: don't use WRITE SAME(10) on device requiring 64-bit addressing
>
>a bit more useful.

Sure, I'll use that in v4.

>The comment seems oddly misplace, as it doesn't seem relevant
>to any of the conditions.

Whoops, it was meant for the get_capacity() check, which I added in v3
because sdkp->capacity is zero while a removable disk has no medium. I'll
put it in the right place in v4.

Thanks!

Chris

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983199;
	b=BuISX+aM+C+mrr55nOQHvsDs268mMpLFcO2IAapXMWK7J+bKAjcPrIZvJsr7ykWjS1wk
	 WrE/3IzV67qBIazKHDu06nX86b2Phkowfja5EwgzAjIi1h+dESJFE4JzdbhezbJEC7GNy
	 fFWv/lMbC3ukr5Egmi14tImAKoGHdG+hHCkYqZExNbSL06zDbU3BNpHfy8/QllNgnW6S7
	 xVP6Zru8PW1PfR5zgboy9vOrzuM5SmoukBh2nUAvii1M5ehs1gz+U8ZgaRXrLbZ1ZPhiW
	 f3dHAzgNIrTpjjHhjCdOuVr8l0wUhGKJ9nJn30S4DQmFVmRSczHPZ8fjohhXzqhoxyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GVIczIryp+o4b2JRyj3uJqqv/swWri6qwuDZ2QgW6KU=;
	b=3oOJ4FtjDO54tc3ju9a5f0FAbv/mJaspYTIVKA8ItdcCXhj5kDKOmOfhWgF2RPPciLRp
	 l03uJ14c1eQoT7c/44T9Yn+GO/uClDHaf0p3C6tv01WZW+sPzRDHVnGZeqdl2RuCipFuB
	 Xo2oKkO/n8WyZPLk8HbrDzYZlJiM8r+1XXGH7ZTUu96u1G5irXmr5mlwfhuwkfCTe8OAy
	 ibgD6Bwqin3B3n3a1O87/t8xQ9DqEhakdeZQDyZJfifdKwmb/Pry0xncmCuov8GIzAJ9Y
	 YtLhkl29azp+bajeJKH9O+UT8Za7zGYc9IEVtkXbTvVsE71YN5KQIqQQezq/n+rqmMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DICU5/z9";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C168606A333
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 23:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C168606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DICU5/z9
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1c00498b978so941448c88.0
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 15:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983198; x=1798587998; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GVIczIryp+o4b2JRyj3uJqqv/swWri6qwuDZ2QgW6KU=;
        b=DICU5/z9ZelJgsQDZ/8W3OwKS1tOLZKUVxruxXkDflT6//D6OpkJgiKWRB+MiBIWEJ
         d36wToOzPD2+A+NFm7Hu99JFxdr6VnyizTgssTju+N89QvA7s3fs951uIYCHdBgeyotQ
         ScbKG31CJUct5Z00c4mJGX8BTAnfxvf9OcS/awflJbJFR5GWpYA5UlNOYbIwcwuFyBrj
         gAY+/9o/G//vGbVGTQY7EAAU8Gf0LbF7Br+L4123ZS61j+BNZIREr/06LUIaE/R88bK+
         k1NZMvM/3cSeOdwY7rmjBh6lcqevVG/sDniSKjyQhYL7fOsfZqtjhW7HmHlA68l8hO7S
         7qPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983198; x=1798587998;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GVIczIryp+o4b2JRyj3uJqqv/swWri6qwuDZ2QgW6KU=;
        b=lJUVCaQvcuqo/PtspL56Aic26mqQR9oQ7Y1dHcKddqH5E2ukdVzopqns6Ca0lyVBDJ
         P27T7mCNzsI0YL81QWF10jzO1sk8dQ9LgMos9PZ/sidOTb/AWqYvNJ03EQULBmhlxGhq
         /3DbdnRp2Ds24JoTA5lYANIXAQ5WDJBZIMLpN0dE6tQlGaJZEOpuO0Cl6Y0ez4t0vAlR
         VeuiM1ec589RQXWLVFo4JI7eiio4RLLv8ZQjgJ/NXCShypHMsCxzpE7ZXtOj42cU2Egx
         JiYKQu0mAhDp5afh+GXj0GIEnjrkYgh7wwGj6o3cevP4Xju4MHjuhkDfyIJYvvW9i2KS
         gVng==
X-Forwarded-Encrypted: i=1; AL+hErF/JXJAv4de0Ucofe/09pAy9qQ7vHWgXjbEwosj4cuSCgU1bWYuf8kRu3SxA3EbcMKyEVKE+yBw7S89@vger.kernel.org
X-Gm-Message-State: AB4q+uGNzlpcjJInx6/Z5Dezupre3r4IrF8odNx5SWwm8LsNpwUwVM8g
	TQQUw2QCZu0fr1Nl3AA37JNmcksCWsk9V3g+YiXt6fCtnu5dd870e++12GAKePLBwQs=
X-Gm-Gg: AZFdTZdrifdI1xdDsFEjlCoV3AKz37PcZy2HcsgxcIWRDLvWReCCNqi+D3fn/KvKpdp
	r/kMr7+nnNe5rRmgQz5mMEEkkmv51rqem3X1Yrr5/stNF1cOAdRX360IY+0K4GEN67HpkqN/fu+
	U0+shYtfQKSMqKz8sVBF/sIavQ/b1i7MskRatxRa5KJkbgiP5j01bP0eN+CEx0wLPPNYt3aAchn
	ZtvqdIH7zz8DwR3frDHSCDnjfDyVBQyNgGMSJi4Z+VwPIB/23IdEKKox9a2VkEL8kRuBh7FfUWC
	xq1QSklZgcHeUbzjb1SYxOyWuEp8aX52zWBtrTk7V0ayYkHyIJjSjV6HjnwcMys8/1Gq9DObV6L
	bFfO8tY4ATdFshJcMZaAkU5aPHzwMdtU5EQIwoVdSYHIZoVDG+z33LYDn4w3wAfCP2fEWX9sBbo
	v6Zvep015nZndEFtVMnH+1EpDPc2XuOwffbI4uS1b/U0NlgFa30N1vU5LdqUtSj2pF1i2xLsvfT
	y94/7MNAgT+6l477gLCtpcOpai89JXERWJudSXct2RfMWglEGJUCk2GNyNNe6RBpsggtvW8IfPU
	VY7yw/Kg3hqol2drpWeiAjD66YtOubsjXyOix63vmg0oP3vj/7h45ZcnKCgKXZPbNRZ1EXm0L6c
	+e+urc3tCSn2WosazhMs=
X-Received: by 2002:a05:701a:8142:10b0:1ba:87f8:19bb with SMTP id a92af1059eb24-1c9bb0c0c2fmr3316718c88.10.1797983198108;
        Tue, 22 Dec 2026 15:46:38 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm36364257c88.1.2026.12.22.15.46.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:37 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] scsi: target: core: ALL_TG_PT error path and sense fixes
Date: Tue, 22 Dec 2026 20:44:53 -0300
Message-ID: <4f331d3b-273a-4320-8b5f-6a9071298826@gmail.com>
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

Three more fixes on top of the registration series sent earlier
today [1].

1/3 and 2/3 fix leaks on ALL_TG_PT error paths. When allocating or
linking a per-port registration fails, the main registration's pr_kref
(1/3), or the per-port registrations already allocated (2/3), are not
released. Removing the mapped LUN afterwards then hangs in
core_disable_device_list_for_node(). Reproduced on 6.12.113 by forcing
the failures in a debug build, with a second TPG so that ALL_TG_PT
creates a per-port registration; with the patches every mapped LUN
removes and the modules unload.

3/3 sends TCM_INCORRECT_AMOUNT_OF_DATA and TCM_SNACK_REJECTED to their
existing sense_detail_table[] entries instead of INVALID COMMAND
OPERATION CODE. It only routes them; the sense data in the table is
unchanged. The rd case was tested with a forced error, the SNACK case
is untested (no QLogic target here).

The 1/3 message of [1] calls the table sense_info_table[]; its name is
sense_detail_table[].

[1] https://lore.kernel.org/all/587aaf39-8803-4dd9-b42d-a132f4a2fae5@gmail.com/

Ciro Iriarte (3):
  scsi: target: core: Fix pr_kref leak on ALL_TG_PT registration failure
  scsi: target: core: Release ALL_TG_PT registrations on SPEC_I_PT
    failure
  scsi: target: core: Report INCORRECT AMOUNT OF DATA and SNACK REJECTED
    sense

 drivers/target/target_core_pr.c        | 13 +++++++++++++
 drivers/target/target_core_transport.c |  2 ++
 2 files changed, 15 insertions(+)

-- 
2.55.0


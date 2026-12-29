Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.66.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547218;
	b=gQ/DmwOfdkFIWkbiJsU9QsiXV4W6b/SjxyrqJOJgmqIbN0kEg5y4AGzCNQdslSKNaHx2
	 +83h5uoQmDpkrgXsTj2K2TxUog/AsSKloWGk9Q9WijOKwxK89EAfPiAfAsAVjRAaaSoK+
	 iM5sqHqU+OE9s2aQarUmbisxt35l1P3b+6d5+B/9j5zcNB0sDNoUOQgzbc8jkRjdkcdCL
	 tdGJlJr3DGgDjn3ghK+AKRjyJy51PMOe9t/Xzga5GxYr4ZVcPDIFVyqI++xdAuoqpuHUy
	 b4Z1wV6j5iYYBzxpse+G8PERh6j6JMgwr8lWj3juA9QPy6arvk2WOSaCzbng49d5kSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547218;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Info-Out:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=hJ7cn7bohY4oBqxtHpekqULYg9S9KlH5NqZ05y5PapI=;
	b=mP0t4pK1UotgEFSojvccGlgEj91ExVrNr/8AE2HLUoOzmib+FF5Ql4MIoedO637JDE0Q
	 j+SpuCF3Fx1fylRh98AgCCEpedtLVgQ8dl0+fBLT3yEzRwU36lgWg4O0eTBA26kMd7MJy
	 mgNaMWJ5lX2qLKS8IENgOeWeJP6lfeiJ3F4cLxaO7RwQDbbe/7cSkuBdGgpzj9CS3sLUv
	 5mLZv4oUFVuvxW/6ETVGdCwV4yaBTkWrBrcZ3FALAKkbhA+FIjZWBiS1MF1c84tvYiMEU
	 jeUegzDlyIDqaT4/T0zKv/zt+LB9gb5mqRYGtFx04KLJxeW8QjsEZ31Tgl9Aacr75AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dxdmail.cc;
	spf=pass smtp.mailfrom=dxdmail.cc;
	dkim=pass header.d=dxdmail.cc header.i=@dxdmail.cc header.a=rsa-sha256 header.s=sig1 header.b=R6P3bCQ9;
	arc=none smtp.remote-ip=57.103.66.178
Received: from outbound.pv.icloud.com (pv-2005a-snip4-7.eps.apple.com [57.103.66.178])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAFD6606A683
	for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 12:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAFD6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dxdmail.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dxdmail.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dxdmail.cc header.i=@dxdmail.cc header.a=rsa-sha256 header.s=sig1 header.b=R6P3bCQ9
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-2 (Postfix) with ESMTPS id AA0F6180012F;
	Tue, 29 Dec 2026 12:26:53 +0000 (UTC)
X-ICL-RepId: 01a2c1c4-8c98-7487-9abb-aaffbee78167
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dxdmail.cc; s=sig1; t=1798547217; x=1830083217; bh=hJ7cn7bohY4oBqxtHpekqULYg9S9KlH5NqZ05y5PapI=; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type:x-icloud-hme; b=R6P3bCQ9Lbqvxfhax0WIHa+7s0Y18zwObVqPMzeNdXH0kz0EZx3gXWDNmH+CEZeD75lEd2I70n/rgajPNcScmxzEQGFiEioUo9wlcgQFV1FMSafpBhSUKVkplYJFzxfKkjloWzLMTNNJIGJjEosRMlx3zxVnzqWBQ/V1ru2DygGsILJz+ODmOvwNODcv8oPJ/+ExD1FqDEFDiyogZL17mgEtRaM0ww9ape4LblvAMakBfsG3/yE8juUcb4xA00GJrcsXI+FBENHi5n6sp0GoCCUNoNyMYOKiiRTDLh/53F5369iF7oLfz1tPMww6vOp02jB2I39bGn9F88danIkg3w==
mail-alias-created-date: 1790174225171
Received: from [192.168.178.181] (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-2 (Postfix) with ESMTPSA id 278F118001CC;
	Tue, 29 Dec 2026 12:26:49 +0000 (UTC)
Message-ID: <239f0120-249f-4d7d-ba19-42368cde57bb@dxdmail.cc>
Date: Tue, 29 Dec 2026 13:26:46 +0100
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
Subject: Re: [PATCH v13 2/6] ufs: host: Add ICE clock scaling during UFS clock
 changes
To: Abhinaba Rakshit <abhinaba.rakshit@oss.qualcomm.com>,
 Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>,
 Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
 Harshal Dev <harshal.dev@oss.qualcomm.com>,
 Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
 linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
 Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com>
 <20261113-enable-ice-clock-scaling-v13-2-258dc817bd63@oss.qualcomm.com>
Content-Language: en-US
From: Nizat Mikayilli <nacht@dxdmail.cc>
In-Reply-To: <20261113-enable-ice-clock-scaling-v13-2-258dc817bd63@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Info-Out: v=2.4 cv=Fc2iV5+6 c=1 sm=1 tr=0 ts=6b33a710
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10
 a=1oJP67jkp3AA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=FseGFa0Ubrda8wqeEFuV:22 a=0NB-3GSlFr1h2OzbEROb:22 a=LUqkXZ1-qN3Q8gImyZwA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 7XCUECM8B-XDNaHnswLOD6_ALwj6Wejl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0OSBTYWx0ZWRfX1MON91P6Q42M
 LjdlokpX70TaNsEewWGOVzf7bpgZp5beuDcBMpNWcuCWxbu/P4iw15KnUvsg9AuuU8pZlXmoUmK
 /3PBVumL2H4ex1lGizePPAYij32G9AM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0OSBTYWx0ZWRfX4BKG8BanumVa
 ULSkcYJHI/6+oG8DOasUNReQGTHumfZtXPFLTEovEtOx5uuFiZjqfD+ixx1v28g3HXK4QuFecyb
 LcDPOU1wrnIbUEgj2pb6F7pl3KOsY4bS3NpUBvidqrvhTnBRl2mupKUX6CiQ9AEwIY1TG8p1yFf
 9L3VNK4zniLHqsQs5zZA5QADDpOnrAalJygDLDj2KE27X/kG4tqeDjUOOAajTRXZhPd268Ddxb3
 6b2rSF8UCkJqwHOWdM1YAqHkzG3zRVhIRdnTFnbE6dSYr3Jb6tE7B6XpJrNG30XK4ZoKk1WSwS3
 WYasZpeWA2wFCYfZo8KLV2uTzyzdjHpBw0JZj0EYCYleFyvR7gar/IqH6IwU80=
X-Proofpoint-ORIG-GUID: 7XCUECM8B-XDNaHnswLOD6_ALwj6Wejl
X-JNJ: AAAAAAABwvBR7rT/zvVDoPuFg72C4w8vhOZuy+Lo7rDiaCyjKW/tpVi7SMaay1QzZKtl0s
 XV/vOXbi48KjWrlU9wYGmkSqcYtgcX1ChHRZvUWFt1v7ez8ruzalREeYMYHCnWsb0wF1bu
 WLpZiF6d4/0GVWTcQ4RF7DiDvbMPdBbazdwBVCherXaSgJHLWRrDv22btovOQp1wHy05nF
 vDZ2xRc7N2/0Bdadyjx8fsS5yUWNP6r7UJWPLa78PoiQaIa8JdJbf8w+pBSRcAunUmAEe0
 2VbOKyzX11hK+r1mOEwRacG14LWQuoUiUDT+ciruSIJI10BV4WnhNZPLW0khwGnfsc70x4
 1W56s3IDLuBm9QB08Ff0T7eJ0+EV/Jf+gBSi/A/EuA1fAywhtFb4oVQJb69ab2mYHsrzJo
 FBkwOnVdAymqJ0vj5av8T3C+NE9h19JQspHYHHXYJ8PjOIh8oxOo/GfpV6wjqQ9BKCkdgW
 UiMOuWZ7ojKfnO6JZjkgOhT8H+o3FxhYTmo++15K8szkoLOySN8Slf1Us4FAyb56RoF7Zo
 hEiSeee9rz1Cc91gFN9ipTZVoS4MG84rsVDW9slJf1md5grTp3SxsAvTwHfayxSfix1P/a
 CEFJAkffNE34SZxSVl3Nyh7Vdyce/RAFh4cf9GUOAb7jRd2mxzlfe/MyoB4T4bjLjUdAXE
 5ddxFLM8xptXHC0ulQtAY2m6YdAI9HxlZ0ie7DxcX4gmH6lvYi3F+YJtjv8GB1iVjrKq4A
 aBWkNB4SfCzhfonIEBap3BuXS3zsDwfs0jvAUrDy+rMeObxYYDie0w3v8iGZW0BnYz9VxD
 rmYvIvyaL6q16HmVQTrg4UmRLSSJVKTKILjMId4RQU3WvQ7De8Kn2/8Ucp947TjXrR9bmK
 lDbw3An+2Gcd4VH3zSusQn5fa4x/S7u8FkVBx1R7AcTNvnVoXtkBVSDoHGd1zmFfVzy21P
 HjqEhI6RRCZ+jt7GPCgZHd37E+NtImLg8cRRs7gFrZi1jzGh92QjAyZZoMCayPquDJK6QI
 jzje3C4eZUtrIVrJGmAwFyNqo8af9/AJwbiunVsb0xwi2r4it6+fHrNd+OA1y6PCG/2m19
 KxCe18ZYBYQS43Col1w1f8e21WTHHj+rsJ8s3Jlf7p9DosOEhaK0tzCNJRrekUPXqrIEqL
 n5G+1fsCXnuBE4FPDH1qqCFLpFz80zzcI+zuY4RSghguI0gerkIV1lvQ0nYkRu2If8euhy
 Z0wVhCp1yKPMg+Jd8EbCIeWOufr2bM0FEZjf7RJDU/rEogkP7L0aP3gM8RmXB/qdv0ubTR
 EUwxaFklqTzoaEZjegLzzI7BkcuypHugYuRpY8OsH/GymPcDwdH+ktLzv0VwQ5bhN/kK46
 by2HAZKfVW/kajCt52bbY61kUahlMLVr8g3WUKUh6mvl3NmrCR+6SA2DItRb9eQ3kMDs5X
 KHaXE9w/nhN3M2+RzxHP2Str0PHIdfBMmhgCbs328+9Vw3pLSaC8Zt35o=

Hi Abhinaba,

I tested this together with patch 1 on the Samsung Galaxy Tab S9 (SM8550), with
an OPP table for its ICE. The ICE clock was at 19.2 MHz before. Reading from
the UFS went from 300 MB/s to 1.5 GB/s.

Tested-by: Nizat Mikayilli <nacht@dxdmail.cc> # Samsung Galaxy Tab S9

I'll send the table for the SM8550 when the series is merged.

Best regards,
Nizat

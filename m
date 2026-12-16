Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441926;
	b=WPP8Q6CEZrduyswOSmo3rkFP8JSf1Zh+Ykh3c839FJjgjGltw87MwDHzPYO94tBEG9RM
	 PwQ0Sw9g1O2iBEM9vGGVlnHtr/XrM2OhcD8tN6scxXQrg+EC7ruYk4zeVdQKli8+D1w27
	 A5sP5Lxte8uWpqAb7F2iKAzbayWE09Xwfxi4uUCSeArw6iNfhVXRYJaL/j7m8/R3Zkh4L
	 ip8/3LrnYtuiu58KZtlCSKd8xnLafX92Lo9HPD1nuQvkwh0GGvBKEYHuYm9xA3kPJsovy
	 9Q79ftDnZW6K6PtD2qbNFeKCG+O5V2b2WJwxgI7t7qTx3CMjEvkZ21l7mLAY//Zhy5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441926;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6ASxm+b0PVzBacUo0FJAAmVDvagnZTifdZaEuUg2Pno=;
	b=iFfZFpNYoaedaku/C2PcGbfihYEdIHvpZ2DRkbmdk1OKQQLQqKleFVj5gIf/7yznlRx+
	 8Y6Gw33N2Mpwz1DBdG5TrUJwoIr61qA8O/ZdWnaq0JP938KVYW6OqwbRRR0hsc296lh2F
	 LYkkqBhncD63GWH+5U8ECmOrVdBmiP0Thod4inhDzbXDG47tOqxUKqphPCpVyaUEY6EVC
	 AoBHs5MPvnB9a0IbLXGRCHEoxj/O91V3g044p8UQKz4InTHkjj9iJDn2t5HqZWboaHlVw
	 xMYut7qShkKbZNTWf2uFGI6ypGWyBcsVAzxej/jVQ5qrNqSBV6RiT6Dc2leBdneyQCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fuAEZw/t";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEC6606A320;
	Wed, 16 Dec 2026 17:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fuAEZw/t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9CDD1F00936;
	Wed, 16 Dec 2026 17:25:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441926;
	bh=6ASxm+b0PVzBacUo0FJAAmVDvagnZTifdZaEuUg2Pno=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fuAEZw/tnSkSYFIbnKg/4N+U40bzDF8U625L0E+Mk7C/wyxoDtCZFsi3IYEwdvTQf
	 73ke/gx4njEXZv4jZ+ll/Oyyx7yUXL39gvy/1cA1SqyyM7P6geMUPJkB9CsquVaTZE
	 NFy+fN2OFWArCJxryy5JV4Hu76zDEW2TDTv0yJCtRQ9TpYqQWKGc2DUYYySW9+yknR
	 xfhHXgevl7nKe1CsQd5XzoYin6kJLaeuEeF9CTcfCS0GzHdB9XLbUYnLw0HarcikOT
	 5OhpjOvWSMp5+fz5hAZONeToPWL0oa4p5kVPrbShD3zxqPPhECmWrWCNhZv6ridAQd
	 8pn9mxDDQ0LDQ==
Message-ID: <sashiko-outbox-273596@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/7] mmc: sdhci-msm: Unwind resources when ICE resume
 fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, "Abel Vesa" <abelvesa@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio" <konradybcio@kernel.org>, "Manivannan
 Sadhasivam" <mani@kernel.org>, "Harshal Dev" <harshal.dev@oss.qualcomm.com>, "Eric
 Biggers" <ebiggers@google.com>, "Martin K. Petersen" <mkp@kernel.org>, "Bartosz
 Golaszewski" <brgl@kernel.org>, "Ulf Hansson" <ulfh@kernel.org>, "Adrian
 Hunter" <adrian.hunter@intel.com>, "Satya Tangirala" <satyat@google.com>, "James
 E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, "Avri Altman" <avri.altman@sandisk.com>, "Anjana
 Hari" <anjana.hari@oss.qualcomm.com>, "Shazad Hussain" <shazad.hussain@oss.qualcomm.com>, "Ram
 Kumar Dwivedi" <ram.dwivedi@oss.qualcomm.com>
Cc: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>, linux-crypto@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <20261216-qcom_ice_pm_enable-v4-4-2c5ffbbcb1a0@oss.qualcomm.com>
References: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
 <20261216-qcom_ice_pm_enable-v4-4-2c5ffbbcb1a0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 17:25:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mmc: sdhci-msm: commit message and Fixes tag omit DLL restore
  unwind
--

commit dfbc7299af9448c105d6b52900da412adc45ab91
Author: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

> mmc: sdhci-msm: Unwind resources when ICE resume fails
>
> sdhci-msm runtime resume enables the bulk clocks and increase clocks
> performance vote before resuming ICE. If ICE resume fails, the callback
> returns with both resources held while the controller remains runtime
> suspended.
>
> Drop the performance vote and disable the bulk clocks on this error path
> so that a failed resume does not retain clocks or performance votes.
>
> Fixes: c93767cf64eb ("mmc: sdhci-msm: add Inline Crypto Engine support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

[Severity: Low]
The diff in sdhci_msm_runtime_resume() also disables bulk_clks when
sdhci_msm_restore_sdr_dll_config() fails, not only when ICE resume fails.
That clock leak was introduced separately before ICE support, so stable
backports tracking only the ICE Fixes tag could miss the scope of the fix.

Should the commit message mention the DLL restore error path and also
include:

  Fixes: 21f1e2d457ce ("mmc: sdhci-msm: Re-initialize DLL if MCLK is gated =
dynamically")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-qcom_ice_p=
m_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com?part=3D4

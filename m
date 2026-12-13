Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3219C606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 22:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyailCx8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZMGXiMc3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jndqw4B95z3byh;
	Mon, 14 Dec 2026 09:52:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797202364;
	cv=none; b=Tq0o8VEW/c5OukW+XBRRtI7yErk06Z4+kXnh6qeC93CRsgr7l/qV/hEYmYyqu+hxpryasMN7FetDheMv2NZhNcpsWutaBMRcuuYHCaipqjSFnzaNwsCTDiUVKrb39XCeHsHNzxMGn8eA9CBClqXNxGW+cx+x+k6256FTzamvqvCKzuvxHT1KEmzOdszX53OIPosEkg+8imTV9/9P4ZL+28orKlbsHQ1zOCWr4cqEVjV9BT5nDGowSVOM3gMLtsCEiZ1Jhy0lqhr3dCgdgHeur40S8Y8edgfffCRQeLl0TBCjYBIWRUwV3n1Qh3oZ8m88P3tT1Yq4Zep2vngk+2tOEg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797202364; c=relaxed/relaxed;
	bh=K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=jIvEhbeT/laO1ezhl5ZXBb5MxImKvZuDUFtWa6/CqwrhOORHy2OzJ34/obPC3ut/8ywAcovy3JmtvpbHtAMN5eNAkE7zF5ohuAYAeqxzh8XH292dgzJnOeAUGyg8kO/BnyT9orBqJa8dKNbQkk7CLEH0Ey47dEruRxve9EcbzBHEU6ENHd6HtNpw72bJfq28Lc+P2+UdiYpx9DlfcGtMgA0k5BzGliTJ3JK5bJS6Nh8r79DpLlOvQq3OHCB3bR1y2tqPJvgGQUQKqrrcYyhn9Ztq9eLZfASpzdE+wQW0u1OxNI+zBsEpSodJbXOGnXo5JgZKouhOZIUDQkfHjJIXNQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com; dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyailCx8; dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZMGXiMc3; dkim-atps=neutral; spf=pass (client-ip=205.220.180.131; helo=mx0b-0031df01.pphosted.com; envelope-from=philmd@oss.qualcomm.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyailCx8;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZMGXiMc3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=oss.qualcomm.com (client-ip=205.220.180.131; helo=mx0b-0031df01.pphosted.com; envelope-from=philmd@oss.qualcomm.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 1453 seconds by postgrey-1.37 at boromir; Mon, 14 Dec 2026 09:52:42 AEDT
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jndqt5G3gz2xdY
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 09:52:42 +1100 (AEDT)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD6KBSd1129421
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 22:28:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=; b=AyailCx8kpsvlMlb
	TkAIFO50emn2JETPKzhvEqngFllWua8SvK82fkgVI8j+GrYNg0Toc5fHFuugEH6V
	WbvFo44bcqA2/fNKC0SNBalWZxJL8LN4pj5Sr4Owf4oCoqNa8E5r5jh2mBzhIvKB
	w7vhfZSFCLBb7j+DedeFT0yNn+4WmSDMTBix4XgLvLvo9KpR0xt3KY/kKNupF/C4
	MMfXMR3ZpHbPCqevu5cgH0lI9XBBECcZBECEciyLO2URUZUabpqzwZOKykI71okm
	dyK3OyDa5np95nDtjIRvZ2BACebukCg7KBgIr5h/MDv6C+1eM9PVtS1lHf7RIkRU
	PuKyAA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygtbq7w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 22:28:20 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55f803d850aso11698711cf.2
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 14:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797200898; x=1797805698; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=;
        b=ZMGXiMc3JMbGnV0p+KZpUtz8UmY4fxzhUTPPfYrwRGUtl/WEwcD1MTClvYN1YJ521j
         Vd9MZ/Ow0nlf4M4FNzgAsaqy4+VEgzbmacBnLBJa0xYf7oKE2bOaRRO6RkG1OPs8IDW3
         AoPl0uu9bnJJpIw+nb/JTwvaFZ78AoR4ZI/fwnCYd+jPNBsjsaqVjETG050+6tvYXgmm
         dfXg81LlZY86Q6bo36xpZqoaPC0xadOLvGHrlSlaW9i2USy//piyL+SHsI5Qg2ISXJyg
         9i4AOyBNiUBIGRx8yNkNxmSHkRpTlTs99DSnNVhaRtUpPxfZ605NvjDUQfc0b9WSMy3K
         y6uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797200898; x=1797805698;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=;
        b=pBkRKV4vBDthGHwu9vcY8FLW2Xw3GuZ7zxGSc+phVugoGVlatbJwi6SmJNVnDZjIjB
         BQWyv41QBkyALTan53iJPT2Ep9thGdekQ+twW6bOte24AGS82rN+qC4jITg3jFbwowQK
         Fgqvev+/+58d4IuafiJddvXHeMY+ob4Go2iIf6KRHBe0593r6vP6lQodEOIYOg6kuH3V
         E5dK/uFVFn9jJz1lQzidrnsaS40Bu8WB58jhA3WUp0a1QQjyRRtItazoRHgu9YnTy2e4
         SpPBmTmVgS1wU7FsjRC+dYyCMO/np0uuzm0dCfdrCfWkCXWn9RVRhcwVODc9hR+flSmL
         7ZQQ==
X-Forwarded-Encrypted: i=1; AL+hErGTT+90HH97HD9OIfkErxEUEevz+czLLmDxJjD+OQgTCu+HHL3tqjg3FUokfVvRbF9SdVTQtR7v/ugS0gI=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z97wGgaMNUmznWaBXkOe9FPXOrj2bpE6PLO9OYaligFnBybTySH
	u29YEiCrmf6wPUdlViiKwTNt2z3vETIUATK/WkzIrkyj1z8w3PBxHCgNccDl87GLseaI5JqcrCD
	HWfHdjrrTsIkHMipGqJEPvbeIvAZoeNRtFgUdoPAn0nxsl94A8xQ51a5HPOq9TdreP3fk
X-Gm-Gg: AZFdTZdFtMo5u6MtB6sSox/Y7h/ybtFnaEGgFdTqgXIMUMvvqNW8hgevjb6tnHo1O9C
	nIXCQCV4WbS4ZTscpXyVg5NSWRPnMlW6SJZR43pY73MBcswJTYM1cMLLNkEL4uHFkhtPQG0JxIx
	C1ntYce/IsWgtuY6dsEKZhYOJMUYQPlm87K+fh4MhSMWk6vZwiscrjb/Q8Z9PBLKdt8X7FV4oDS
	zzKaQWNFFMpMLNsww+LbFirkEzqm3f4mXR7TJku65UA7UBAB5xu4EHz6sm5eaHfYbhj6eEDpE5+
	Emdmcj8zF4F5zfhR34tCwX67rWsrKtAh0BH4MsQYk4PflXhA+hQDsIX7AlvDAeqft7b++EI60C3
	+vgkX0z0JYlviKbWFhnLJKR76udI3rDdy6jXDeZJkgGEXiGx2fO5lDVq+TtbkDRkKQaxytCCEK1
	qYzaMs2dDt3AZm8APMfw==
X-Received: by 2002:a05:622a:1646:b0:560:247e:af62 with SMTP id d75a77b69052e-560247eb3fbmr7250571cf.74.1797200898413;
        Sun, 13 Dec 2026 14:28:18 -0800 (PST)
X-Received: by 2002:a05:622a:1646:b0:560:247e:af62 with SMTP id d75a77b69052e-560247eb3fbmr7250241cf.74.1797200897977;
        Sun, 13 Dec 2026 14:28:17 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261266sm6341703f8f.46.2026.12.13.14.28.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 14:28:16 -0800 (PST)
Message-ID: <94e10187-70b9-4aad-8732-80e3e6458a61@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 23:28:13 +0100
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/8] serial: core: add atomic framed transmit execution
Content-Language: en-US
To: James Hilliard <james.hilliard1@gmail.com>, Arnd Bergmann
 <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Richard Henderson <richard.henderson@linaro.org>,
        Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>,
        Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Helge Deller <deller@gmx.de>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Yoshinori Sato <ysato@users.sourceforge.jp>,
        Rich Felker <dalias@libc.org>,
        John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
        "David S. Miller" <davem@davemloft.net>,
        Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>,
        Max Filippov <jcmvbkbc@gmail.com>,
        Alexander Viro <viro@zeniv.linux.org.uk>,
        Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org,
        linux-arch@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-api@vger.kernel.org, io-uring@vger.kernel.org,
        linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org,
        linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        linux-sh@vger.kernel.org, sparclinux@vger.kernel.org,
        linux-fsdevel@vger.kernel.org
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
 <20261210-submit-serial-framed-tx-v1-v2-2-60c1edb6974d@gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-2-60c1edb6974d@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1f1c04 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=j-Tuh90M1zDYSXcz0NgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA4OCBTYWx0ZWRfX5jXteX12dvfu
 j2TQAvR8lxXev3xuGan2T8VnNQHvs7Pv1dQITzC0fVZlN5ikRRmqqFTgA2TLmK8hrz5xMRR1nVs
 eRNDCPSJ1QH+CE+L48MmiQD1/oTVCLL3dRqD0wdKL7kyGD//SLf1oj2DePYWahSLYWCk0Gr5Ne0
 AOdfAlGK4arjb5Q/uZwsndFuYcc6v2677j94CQSJfAsSE4T+Iqru+j10p8Sm0BsIXPaf2pkSKmA
 wiwVXbetvrwdhGc7Wpp90OGg5lFh7RUJ0pXd44x4mQk6qRFcO4ms/yF/+tJ/lo4ZNHABNYHjI5n
 hawT+Y8ActK2PwBp8LpAwPj7dH4/5pQ6lgUDHFhmoxDh62FYXB3A3WNrMVtHb3O5kJpDDHjmESn
 recsP8Q9xBuBvEDE1fE/hknNurKb15Mu9V8mhG22G971Uj5P1dxmFdfHHv6tF2tG3IThT6EjMJi
 WU64i5PbGHy5mRMlz1A==
X-Proofpoint-ORIG-GUID: HnPeLYIEjOzJHdxoPUYnflIRIRGpEpQj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA4OCBTYWx0ZWRfX1dgLdm9+Mr/c
 1iebWw8A/DUbm3KnhfKOfKMNc58Qyg4p5shHfsOooqfHHi6FyrOnDMWMzs3PugThKWfO7d4p9tc
 k0v56H+2wFaMu1l816NXfLCM61cF/44=
X-Proofpoint-GUID: HnPeLYIEjOzJHdxoPUYnflIRIRGpEpQj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1011 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130088
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

On 10/12/26 20:28, James Hilliard wrote:
> Ordinary TTY writes do not reserve a UART through physical transmitter
> completion. They cannot express a group of indivisible frames separated
> by wire-idle intervals.
> 
> Require a writable file for transmission. Copy and validate the bounded
> descriptor array and payload before taking the TTY writer lock so a
> user fault cannot hold off ordinary writers. Serialize the hardware
> operation with ordinary writes, termios changes and port removal.
> 
> Drain earlier output, reserve TX and let the driver release the line
> before the first guard. Reserve time using the driver's start reference:
> when the first byte cannot be timestamped, the minimum interval begins
> at transmitter-empty. Count a frame only after the transmitter is empty
> and the requested guard has elapsed. Defer priority characters until
> the message ends. If the hardware cannot reach a safe boundary, report
> I/O failure and retain TX ownership until shutdown rather than appending
> ordinary output to an incomplete frame.
> 
> Provide driver hooks to commit a complete frame and to bracket RS-485
> direction changes. Export the TTY write serialization helpers for
> modular serial core.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>   drivers/tty/serial/serial_core.c | 629 ++++++++++++++++++++++++++++++++++++++-

Too big to be reviewed (at least by a regular human).

Splitting suggestion (also helping bisectablity):

- export the tty writer lock helpers
- serial tX reservation (most important change)
- framed TX caps reported
- framed msg validation
- transmit framed msg
- RS-485 support for framed TX

>   drivers/tty/tty.h                |   3 -
>   drivers/tty/tty_io.c             |   8 +
>   include/linux/serial_core.h      |  68 +++++
>   include/linux/tty.h              |   3 +
>   5 files changed, 694 insertions(+), 17 deletions(-)



Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43676606A329
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=GXxVIVLX
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jr32n5k8sz2xlw;
	Fri, 18 Dec 2026 07:55:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797540929;
	cv=none; b=bDwbBCxANCoH2xxOUOIOrbVqkP3LJDKCvPWUitn+PYLR4V++6AM5XWnyCPfk7/gAb4mYg5thOwPjQMwPpdSFi0kCAIx4GOPkBTP761+oZArB8KhNLf2EGqHwIvKgoftyhj2ExhSzFXEXjRvMVpvMgoMH6hdS/9QXAUZsE4GyMHps+d9IJMCZ1cA/0wWr4n4IUJehyDAx3Y47b/bDT3ejXDHWfPrXKEGAZh7Y5Lki3R+h1r/KYQBUAOgu4RolfaCYlJPylLN1XidxPl6BWJPx8481/j/XiE4b/CvEeoltH7hBxenVvDvaPDBI4VKrgL43kvfq1pTw12t9Vz7o/GE+Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797540929; c=relaxed/relaxed;
	bh=dZ4H4E2mSMt9Hp/CmK4E/IpI/WHoznr8nFN/rqUSoXc=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=jfCjz4vciA0dBh8S4VzLYgab7Z73/9EFpxAWuhwwjMWZXy+G7CekX0xysyIkVtMhUqTmF6IcyRTxcHAusrqABNc5/S0W5OpVwk6vGc0raUO8awySvW63mrNcJJhTdK0hwMR/qT3PjCiyrDuw3xPCLuZPGDo9dciBTYIEnBI0Mp4SqETRSDZs7z0mUrJ+qWvqbWOQ2h0DtWOuAtyfUy2FvWNicECycIJiQBYhjetapL1k+Wm3M6QBpUjTzXAx+TyfSRgVY4LdwR8FhimCB0bjmGBewfEuDcF0g6HJ6uQ1BivfJ3dsUmAbm+Kqy4ng4uvkTW+BhfGUXeb7ru4bgLDIPA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de; dkim=pass (2048-bit key; secure) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=GXxVIVLX; dkim-atps=neutral; spf=pass (client-ip=212.227.17.22; helo=mout.gmx.net; envelope-from=deller@gmx.de; receiver=lists.ozlabs.org) smtp.mailfrom=gmx.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=GXxVIVLX;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmx.de (client-ip=212.227.17.22; helo=mout.gmx.net; envelope-from=deller@gmx.de; receiver=lists.ozlabs.org)
X-Greylist: delayed 341 seconds by postgrey-1.37 at boromir; Fri, 18 Dec 2026 07:55:26 AEDT
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr32k2sc8z2xlh
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 07:55:24 +1100 (AEDT)
DKIM2-Signature:  i=1; m=1; t=1797540919;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:H97x75/hooh+3hr6UuwwcqVvM6/k
   Qz9OtOQIps1j98swBxV1lSEO+QAy0ThIzac08MIcXgoLnyqOVHwPAHpnlckd6k5jhdlhhLaer+p
   3O9fnzxtNnXgQyc4THJ+DkybkxLVqFBz8swlqnT7EsU4GiFDSXnBvXCTNRtM46ZG30J9xVv4691
   jWcPTDqePeCq43C4LaAm863oU3RzN/FTmvXzamTMGrmrOS9lTpNYsodnK57ycJsKTt3eiNah1/x
   XoPIE60c9fSwjJEuvJkVdcsQGbrOAOybVUILymWWH2zbKBDA+C5vR3FipxBXLDZ20C3TofxlVmg
   rkZNhLbkfAGmMw==;
Message-Instance:  m=1;
 h=sha256:
   HVCiud0QihuoRnSA4Y6tpv0ZPoyzohkmc6gwd99wjUw=:
   dZ4H4E2mSMt9Hp/CmK4E/IpI/WHoznr8nFN/rqUSoXc=,
  sha512:
   tK4WO2z7FxpeCuzz5jhdeg01VUZKvlVhNxo/GBjH6R7CtTG7q/vexMOQufb4ChRAgBaNRFPYMmjIRs7f7LwZGw==:
   1/mEh4j9OoQRKxXPBgt7atFQyNDA0XYB3MyJZ2CZk1GJm+QCaGct80rhefRx2Fdyxy+J57MDnW2xKkd/2xtcyQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797540919; x=1798145719; i=deller@gmx.de;
	bh=dZ4H4E2mSMt9Hp/CmK4E/IpI/WHoznr8nFN/rqUSoXc=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=GXxVIVLXR8isyp7vVYqPrtDc4P3vfI18ovV1OOaujoQq7lu4IG+eOozwxPgOR8jT
	 DNj6lSXh59gMDHfsgWi/Sa46YutIKpo6uyshx3ieCtkRTSUBtakd/txjRwGHNebk4
	 ZWWRXpWUgo6WTdmtqqkvGilSTTL0520/F6gipYAsbYhZF+tdIXFRr4LEzwMYxDslW
	 3hsZh+uRngSm5xfU+mvvD7NveuxkFCBS0vh2Of4yjB3HGwe1T5nqqKkKwX8vT77p4
	 ghzYOx0iPUi7HAUxh/PZ/MqGKr3AhZ/6zhb3NnvT1qtg5BssZaqFxNkQ6qmw+mcMF
	 lzMU/1rilG6v21LEqw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MuDbx-1yWX3q2K6P-012cMX; Thu, 17
 Dec 2026 21:49:35 +0100
Message-ID: <45019d62-c862-4057-8c69-972f5fb615f8@gmx.de>
Date: Thu, 17 Dec 2026 21:49:33 +0100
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
Subject: Re: [PATCH v2 1/6] uapi: Fix struct msqid64_ds for big-endian
 architectures
To: David Laight <david.laight.linux@gmail.com>,
 Helge Deller <deller@kernel.org>
Cc: sparclinux@vger.kernel.org, Geert Uytterhoeven <geert@linux-m68k.org>,
 Chris Zankel <chris@zankel.net>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
 Max Filippov <jcmvbkbc@gmail.com>, linux-parisc@vger.kernel.org,
 Andreas Schwab <schwab@linux-m68k.org>, TAKANO Mitsuhiro
 <takano32@gmail.com>, linux-mips@vger.kernel.org
References: <20261216213059.23508-1-deller@kernel.org>
 <20261216213059.23508-2-deller@kernel.org> <20261217131210.0c2167de@pumpkin>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261217131210.0c2167de@pumpkin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:iRQG2PqB/Y64lIdEiyAfuBMwbh7GAtrORaCnoXL0up2lDT4CNnj
 4OEkI/nHo6K7a+vYIRxRcEsG64CICifbREeTpboop1oY2/X7zA+ld8LMSJZmGwojuFPdcUr
 4RMSQbkCDW1CUt6dU1Xd4bY7jWVSwSJQbXl5A11CfeZPjgmoz0aS5sbFH/cvTaYwiqTL0kq
 iQp8pYPHjrwWxqLOONbMw==
UI-OutboundReport: notjunk:1;M01:P0:upTpK6SgobY=;YT3FjGkBvgelBLiVq9xfK2tzEmJ
 SiOwwntehrroBbe1iik+1SlYFKfy+aXs5paTB61AAAsm5Fw9E+Hbs5g0zIKEfGd9DsDhd8Pfy
 wordwImvkSgLYAAiFGE39oxE9yj17dfIlwvXcBCV/0uF3N5jgx/Qec4M9HskUd+M+OVItfgCR
 p53DKAp5tnzvuaCvOI3AHHJRSxRi4iLs7FHLEZQ8/kbVoFaV/D/rMjo/V1x7hmUTcx7a8SFxh
 aGFirJ8M4+slg3Y9dW6CH9tnjXPLEndIN/yIIGD5ib+Cbdc/U5i7+cZokZCLwDaSxo+LwYJL8
 xwku29byME/v/P1sqYNPF3D6Brk1NnSH3dm+1SrpchL5iG76/Bn67/P2sKa5XeF7yRTHscICK
 cG1y/exKk29Hb2KT3jeUwn4gyUb9G4dyw32vEAU3v1h/8P2znB/5tHiPapnYhDKwwX5xbADSI
 8nj35aB9GYGesBRl8yBekIYe2fd9AIwEPmoJjZw+D59oWjXUmwF+9Ae+bFG6XuPEZXxDb/ut1
 VPO9+TXmQiqpkAvY/60kQk9qRMQ2X7Cv6RtarKTvnB38jeYI0E/xUna0ZSvR4ixxeqTd5B1nQ
 W6cRX53cvB4JoUpeJvU0nGFf/nWq3r1SMEae0yGjqmXKwR/ivDheQeSTTwOYclFoyPuSePQuB
 LkEClG0/mxYDok8jDEEKce3EEVonjFf02c76m3DtU/GCtzkRJLTR19+c3zoWeMDRhb3FgUVNP
 UnQMPqxhIBg8Q3svBqtvphlcZpLkYUiZK1zGcz/UkuHrqWvOK1bxK9A7bMhLqLjpVdulIL/30
 g5d4PQeZuwR8G8/WHxMSzVmCTTyE5/HGhlxllQskcwTI8P3tbXz2IjOl+6Pf1d8tQPtg3vv6s
 HpiXReYecSdyr7eSDg10f6QfP/9Or5SiUV8rovV0yh+luP0Nl3KT0zgFcoscz7QmwDraGQOmI
 D5TphSZ4UwnhpzSY7CPjp7vEZuCMVPeXjC5eZz9PjhsQbU6XsPiX/zUXBzKF92Ir/ihK1Qdfr
 s9GKMtFtuLeMr/JWZJlY7X6jrVlnVUEBOclBYxZDwK0XCXzum+VoghEf6h0sd4nWV0tnEbDWG
 63kOHJj8RAi6/pyrrH6FMT+pe/x2WFthvTmKKgrb6ln5CoAPnP1cifdc2DY0DtGOe1EkzOV62
 iqeFxcG7vPHcXgeq+QqoghwzxTSRvuXWW1/HawmSGFcw83eJqLqBJKzq+3nh4g4dHYs77VYLL
 rRZjZIovuLQyydtqCmNoY/PKAqdXIkyoWjG243NMiYLlGoEbFWvd3jGwDdCorXQxv1T8ca2EG
 eTw5E+mXZgCZI1eLvLowJ+lW4FxB1FaOd+KzGzFJnVs9+dnzp1dftZLF2wSfjgmHxo2p6/Qyo
 bcxcXlFARZKtclJhV0MAMLV4ERcoD8/xIAvE9VmFVw2S+UQwgV7hny+6OKKJIsHBEgb+IBGro
 E0CVfQfSKkUZmVdRalzeMPQKo7q+eQpvMMnwQ+5Gt+UUP5eseRwM30n2qR+VrznevRcyndSJP
 K7KffD5H5rybWVDXRsoVsfKJLXdxQ3c6fO2PH+x4xNunZKkE4LalFmb8ny9o38nDQiF15Br55
 Irw7233b/W+XIuNagbYNAazkjDA9cZdDJ4sbCx4o80Az4BNzp6XBlj8wxkzXF6Kt3Sfpu0pAv
 e4Ex1MnZ8KHDF3GxqlBMy1ehGMgiblBs2OT5ooPZVQ1tpHaTL64q86f408YEim+RCLjfkLpFr
 pXMZk0cp2WbV9jD6NZCASj3weCuJAwvW8z2YX71WSxsNNPjR/0yP2YAVOFH6iWdPxwV4/A+1S
 L5vMnCVZFPL4dkvCTnDGv7i3V3D5JXr8V8BsSL22tyM4DBeKm+qr0vF2JRCLV0hxcHoCohln8
 yAQamtkjx0HZi5s+WuJiN60EQOBTpgtvSOK5sJjSVbo+dhW/iIM3ERmsEEBtu41fNoB6QVwMN
 MJiglmNOgoRLOk+ubdf31gK7PAYkIBFFxGjy139vpwpJ/WqaFD0dw+Bg123LAA9HY/F78Cygk
 Uz3dkiy2ptKpZRjbfkkkqkbDofWZmfaWLV2xnmpLcZzhQY1qPGGUMWHauiHQ7pZCApXh7a6+c
 vTal11FXQ9DC39rz2baBPHBv0dpvzU3sVVQ5VgV0qQ9PSMxflZ2I1YQvDrWyayYFJVvuhzXao
 FtYD/GIpk7cnefMVCvwxqsRusR7jgOIobys9DIuRFe+1T8vUp4Lm4eSZGqWdx02jIU5OLuhxK
 BReoTjgqB8ghZ/8a8buVIgKZTQkBihBhSn7AKoyuFA1+1JJpIoKhe1LK1KjAf1z4clWh7okG/
 yLfIDnJ7ZgoMgVLz6Kb8P5+9E7wOo+h6CE7UUqMaLgf+Ca9Rol3k61mC/P0REY78HtxoazaV5
 a08i7DGQSIn7+8mBiEhD7NI4Y0i8jpGzyjkaB3cWXWm27U9+cxZyS7APiyxcOThouSPGsSFDQ
 grpYEW6beAp1VDTh1mcks86DZomqM88tOajVxN7qNh3AvWtf4K+sk4tsI7wxfE0xDq4szZdkN
 587jSO5ETwTAK0ViNTPXcilQ/DL0aFhlw1vx4SE4n8bZHshXZgyyJ/Um9fE50JllGBXcFNwoI
 XxhL7FWtfFzjzt8YU1441PQfrcvv52wbfeSaDlMwYF2wi74beBNgkUAbQQWC4igp5iihqhDOI
 pSygQcNjNLRfr8iZU0cMsgrwrqd59oqHYgFYc5uB8KKwu2Va6EDJf3zXYLaJMPp+HdPZtZ2th
 LQPUVUz6X6dTRf7z8NtkwqzjMHuiJeCOdooiO8/dLRZoAdBX/TRbPXeXOynWL5hPsxDOHA4D4
 S0AagHZOXU+RDrIE4pAx++FbEFO0jGFdhH2ExSLpgJr2ASYlNMPYuXUPr4Gn6OGRAnRZohwKX
 InOI+e7C24DtvRpe0Wlf/XLTjU1YJc3dt6I2FTgVkAEtkouIRCzXtnJuy41GQT6EyXYzpg3c1
 yCPtJYNlDivKoJLmI2RVYijuCl8gWW1h5vyizUwSADVYwtm8cczWLrt18ImP+3SvG/n5J/mZ+
 UQ2sbB02G97RCGy2JVkndKdyGVo7lSKtedhEZr2EWqMbH+eZBEIAXcU7SoOA+k2/e5dtvcf7f
 L/xbodGop1yZFirAXp+TP4P443RUlDBbLbNHTPjs+zt8pH37fzyyG+XIcj+Uoxg8EX9VxO2sP
 BvCm5gLQT1/4PLjulXqzNRlYLpXOs9AwUWeRvOdwIzuMVoDmab1cAvHHZBKjxTqyt1PSeEjWH
 47pCrN2efTdM/oIcNIGrzulC55B8qiYawBFM0QS0m3ZN2Zc6A/xUEfdkW+Hxaa026IBuFNp8A
 Qe2OB7AjMuf6DtV9qaTFiaLln+PnJuhfYPX01F11YqcGbPHkC39E6qwEl9QoH8qOTCWIC7e9O
 CsN0dotgIDeAxp8Rwvzor8NJwXIQBYGqmfp/lQobrl8M1PEeAgj04PIv0Sa0dN7WgA6z/pIn2
 NaWls81PN5toKca5aB52M0nTRSXeOTm8hleu4pMtUQKYw7tqTFW8e6scqI9zEVYY7g3K+6WGR
 iN/EocSV4kQ2AhtN9Y6eShBw+nyNdHH4lawTOSdgSxDrI6uUFWzh2E5LRLOh0Qu/L9Y/7k7PS
 uUw6eC7vN05w/pbN2uA0QzviCyRCnVum7LsJZ4RVtXpl6rPCc3EvGyW+GSLsHQo0IE7PSs/fv
 SXPO2OYhzAmk5F+lopOW8DuNfKBzVTFz2WU+HaAIJQMWEUna63T2247ALL9Rlojv9qkLr/RqY
 bNhQvJlNUDULCh+Zce6+gwz7Lvewx5VqmZAlvNBcQze5Jkc16tYHGMa86ia4qa433oFwXZ05V
 I6z1CBNBom3joFvRerL85rRFQ1ZaQIrbz1bUGkyJDxhxardZkwLsddNIKM3xK55qqaRD9wCMf
 aA9J1ozbhg8+S/nj4+6hscCh5JrkexypSUwahApKWxWk6EZgGzDP+Yga4ooaTArmajONY91tE
 05sYdxdxLjFMh9MXf1L8wAn0iG1Jxp/gYCzQkkrq9AF/QP6j1ytLPp0wwbSraJLYunJJbVN4l
 7Fb+2ff0bwWgL9qbEZ0O1DAncD9ywQyybr9/ZtCgFaOua6vMCtMk9rSASVcfVt9bUbdaxJLJR
 gKtsfGNpwo5jVcVT9kn6WpPY8vLXXEtuy2nN63ywIQtLcQl9FmgxcoCq08BinWzYOIInXlbNL
 ZJiEjn8SYndM32/mJRa15G1ezNkA7UAV4L/Z2WeNqCd1igViTd63QC2SJnNoRUq6Jd142TH6m
 HHJ6Kx+fmCdwrqWZLWfjDQcjeAX3xagQ2bTMgkcfyOKoiVestrowayVqOyvfbp0QWoeVLrZfy
 9Pj+XTrPYxdIev0aag8rQEk+G6kTwUJCPdxMbtTJpmnS4ChYPYNjs4HEhWmysWgGJ962CdRha
 G26P9HkyINHBQDKD5GUU9kDvoVRCmL9g1IbhCPilWIOebB8X+0gr3I56c5CQZ3vgD1KqiNdmZ
 WTSGiYMfblwCZjlCzMwX1vU3/PpGcWxEBmOs3Y9IkrawQn2/GVSIlVDHE9DXBjYd36Wi2ftcM
 nb2J/NlI2KhvWuEhI+L7jLv40PETFT7LnZAg8VMmvsJxEBf3e6WLxCVM3JKy8oyseCC76WEpC
 aMsZK5kRxHjxoesgncq+ny+zbbIlHjGK5fSwxgAlbvYJJKwEAfwcgbzz2jMFWwKynTn9AaMFo
 NaTdaJ+GTljrI85Nq8/Pqj1CdY4i55ji9L2bnPeO7MG19OP5bual8Sx1vUIXqF+lI6DkBBBPd
 Ql+9a9v24SCEbz4qPgBXpkBAnaJ2BmkjKsIZxMkf3ytlT+EzLVEs6+ONSzMmLBHwAUacX+Txx
 joEO6+vlbOfDD6x3xLXq/sPXtRDIiy2iXc2D817Tbkz+kt0kI5Ecp/nH0WO9IpA4/md7fZ1Rt
 RzpenM8difewzPwy6ifB/SRevAUAvK3u5oThakvE8/HQ4LygYx6uBxNDM02hkjRyrD5tIL2gT
 337uCloJimGCer9uxvdsJJK3fPEQfi5kcKu0U+Lk0ox1vSitPSJ+NjqwYt7dRadIpxNH1o/jV
 cjJLiTeqzrfXfWHZF8W2Cr5X8ocGt3Ud0/Znfk6R68XWDiDhnrHEeSsKQ/ctxI/j16UGrzOQW
 4uQTuTwESkHVv3rUZJtuXmghzyawmCIHw6/cl3PzhKA9tf4vnzDjvVXf+/Jij3YueWjIa59+c
 ZA7Ov9Vk8SHVdCg9+rtRC7qqYOl9MHuhMX5AXK4vO/V2LUZ1gkEGZ/mPVbWXe5v2NQOYGXJZq
 X8b0cSb9nvNAFWFqvzkdHjL70TuwynILPrulGgfKlOSE5cKIvqiQhGiACwRLkfmP4ysuw2yvr
 I8szLLs8L05KuTJPFKJh3bkIVRjRfJpQrTiufXbVhJeJagOWgJkiFdOunVDPh4VXd/wOuRd1d
 eWGnc3qRtu1HZ+wvMjHxtIi9GUZCAju8Jm1dLQR7EHM61YdOXKx7zL1mR3hYds3UQS+T1QDwK
 QdkbmLF4d02AmBy97OtEA5z4Ahh7/tRNMqmOx3T1XZ24Fdk90MQPdphm7BBiZUszjS3c4iRdI
 WZ7tXp3+DCqoTU2oP8g4HsVu5JEwT2qddYvEsO8kcB5ZQpGtz98UcfJSMEDF/QKPtTb94ZkGA
 zFqxungzHqLCzjGNA/nb8CslWErZwqmMmFQIckK2eWYvwX0W2qTau5RujRcNF0beKoOo4Ooh8
 latxY2kLm9xNO+voFy8u75kOFlHylGhsBZmLUn/KDwE7CwfoBJC4lsmEuCgcz0QXXcHrkRp/K
 /i0pDF8paIFqvR/rdaCFkpaRVZkDFYLzrBFozl85ktVlmbS3xf3AKNhzcEwGrGPikJ3MQcXjO
 DEDs5ng9h2Yid3oxgG5knv5JKoAg+fqgi4WizWvJYYyaDMLjUxfNoS7zP3ia5SpFb2cqWyBpS
 VeycKe0Sfikui0ax7GHEnTdwYoBpev+c+xZtbz5cElrIHCDMlP9b58v8duWjTtlhtYDN5drPQ
 k/TwuRQEYSAYXIoq1Ov1G0PRDZ6cuI4t04SXWIGjQDYJ0uFthKYxZl+NTgMp5HkYzJLdZb/BH
 p24EAxtklce6j8V5v1udLa+Gmmf7AblskMMT5rd2k+WZ+/grG0p10Xzv/EmjsoVtkybwowqVX
 mn4ZQC9AeLYWsrYmCkIMWufOh7Ry+5nBcFQeFA/EaBD+BKSOJpNM3ITdYe8Az80YXuXPBfn94
 d+mRj9J0aXyr+/YQi56TzF3D3gNbX5xqISbv1Ym/1+/7ub1lB5cCcNsIqTQrqMb1q4xoidqQu
 NQV5ueWn/0+XwHvPwUysWJ4ud6z2OTdbDLPNGnDm0Jt0Lk4gtceOk0sPulsWByTIYueDtDIqv
 7ghCYTazW+LbQogh6LaRQF/0qZM0joN/P70k8UhSdG3vZlsm3dqTIjOft3PdzdjMKR1OyPpf1
 +eRmpcyet9AE6OusZ85e3YkpgnzjqHdQkc2BbQDu0qtCITB+gPP4cKXEynQEA1f1aN4PaFxs5
 NnCwJ/6+nPrmkqP+qwkClqnIRHFuT055ArhHIQP6CS31QipcT7SWrD3dHMTOXm1yO5nRoNcDr
 rpHlxVdhNaA32+hgwe8AtkD1ByITPEGUx2u2qdaFnAdHYJA1kG6mLtddVpFtyyGF5W4998i1F
 BIMaT+NlHA54hFH1W98GXhdhZOCSsID3/SMyu4nidYBTFx66M71ubQZzPDvWPmKDjoIq3SGyF
 mx28lu7Lxf8eVRVvmvE5GJB8mVRB38oQCTDoA3X6JPlxlhDAg5hDQqUnbwYNiyHrc6NKvb6Xx
 FT4CiTB2qOLh4xLfs6+jRGGMRhC5krkq3m4+ptIqGJu8VrXsDNdfmH4WNtyQT47BLRhO0lw5E
 U5O85grnBg8qzhXd5X13VOFB8SnrutG5zyNTd1OKIQzLimHTGCG9P2mJ/971BQX+JiQKrsN2X
 M4UT6RknAPXVTayhAhg7otT3TSqAW+52OXjvmnxUbK8g1T7fiBIZu7QwIuWTUoRP4Ygk1pze6
 ZjWeWqVSJprh0jq5NN2n2/sqjS1TGoEOgKKu6BA0MNSauHaKgOEK7kH5fDDwzomh6fbuH2Xcx
 CGhzCWoFP/AGgY8huW88oLNzRrO95TOxhCCXGLn7dGVCINCM5Xi5lY7AlTZnHpD9CxwaigPzP
 QgT7fhWO6oLdcJPoFWx9tzpLTpcseeOcpO4rTTBFpogzid53uIVrSm/wmVENfVWA==
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 14:12, David Laight wrote:
> On Wed, 16 Dec 2026 22:30:54 +0100
> Helge Deller <deller@kernel.org> wrote:
>=20
>> From: Helge Deller <deller@gmx.de>
>>
>> The comment for the msqid64_ds states that:
>> "On big-endian systems, the lower half [the 64-bit time entries] is
>> in the wrong place."
>>
>> This is wrong and does not reflect the reality.
>> Most big endian architectures in the tree have an own copy of this stru=
ct and
>> store the 64-bit value at the correct place (high/low layout).
>>
>> Drop this wrong statement.
>> In addition, add the implementation for 32-bit big-endian targets, so t=
hat
>> upcoming patches can drop the architecture-specific headers and switch =
to this
>> generic header instead.
>>
>> Note that this patch does not affect 64-bit architectures since they co=
ntinue
>> to use the 64-bit "long" entries.
>=20
> Does that mean there is some 'really horrid (tm)' code for compat calls?
Yes, sadly.
The reason why I came up with this patch series is, because I stumbled upo=
n
this weird code when enhancing qemu's linux-user emulation for 32-bit big =
endian
targets (on an x86-64 host). Getting this right with all targets is quite =
hard.
sashiko-bot provided me with very good feedback though.

Helge


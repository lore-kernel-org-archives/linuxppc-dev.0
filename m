Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3CA606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 23:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=n1tUQSxn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfHcz0jksz3f8B;
	Wed, 02 Dec 2026 10:47:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796168867;
	cv=none; b=QcZMlAqOEXkFI3bmfwyQQYfUzVk+dy2HYfOtbOVreoPQFZjtJ7LQgGgCinrvxUEnHmD7fJyk9snS6j3HJ2xF6ohE43tp4cEbOmtzawkcKI8Wk3Y7AILPRE68rByLt2cUKHjDy2rUzDRdCoz9ejJuIgIDoJLMOYwKPsYp2Ax4gbxHRts7ehM3C1EvJxIdMRnBNcdrwZbmPsr7jZ4Pshmdg+De/m1SPpNzYGoP/xKk4yj7ALQ6EGXPLgerN9GdvRYd3CesCUKocV8ZWjcmxWYT3SChxKfjzC+DNgFglCfI7zJAAjZ1iCgURn6+XCyB2ruimbARj/uaziUClcMfD5r4PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796168867; c=relaxed/relaxed;
	bh=UR6eqh3yA15r6sKwNTtNAbyjAqsdmn3caj8JfNzYZiM=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=k5t/OoRmyp3GPeywxhThW07V8WSJikTfUxtMBV/88nt6leX9WTX9KWW6KXZbnhBYFEBJFi1XOt8WdkL7PnrBq5SFminknoe3iCwJPEbwfwiK+sB/gNhNJbevd4XOtHTYh8MXb8qUg7m6RS7ogU5LlElurNdA3PgCT7iKwQX/ar6iIwX4apBGPaXOKO5k5K0ye08Nx2C/tiFwisE+KXX+yagC6lSzNiFZzBx+FkQuT9GWBhKw2Mplf/Gk328L2iJG3fK7gySMcpDdnxh1S+MCZ/PgVtCngR6cZuCrlmvvVrQxXHJR77BXQKS1VBPSp0pKyXmJdRIdcYLVjjF1fQj3+Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=roeck-us.net; dkim=pass (2048-bit key; unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=n1tUQSxn; dkim-atps=neutral; spf=softfail (client-ip=44.202.169.37; helo=omta038.useast.a.cloudfilter.net; envelope-from=linux@roeck-us.net; receiver=lists.ozlabs.org) smtp.mailfrom=roeck-us.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=n1tUQSxn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=softfail (domain owner discourages use of this host) smtp.mailfrom=roeck-us.net (client-ip=44.202.169.37; helo=omta038.useast.a.cloudfilter.net; envelope-from=linux@roeck-us.net; receiver=lists.ozlabs.org)
X-Greylist: delayed 340 seconds by postgrey-1.37 at boromir; Wed, 02 Dec 2026 10:47:44 AEDT
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfHcw4zK5z3f5G
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 10:47:44 +1100 (AEDT)
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id YSUOxXaZKV16IYXSYx11dM; Tue, 01 Dec 2026 23:40:30 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id YXSWxLLOmVgiyYXSWx6rJr; Tue, 01 Dec 2026 23:40:28 +0000
X-Authority-Analysis: v=2.4 cv=RPOzH5i+ c=1 sm=1 tr=0 ts=6b0f5aed
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=zkqkiKoCPh49ZjRIWbMA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=UR6eqh3yA15r6sKwNTtNAbyjAqsdmn3caj8JfNzYZiM=; b=n1tUQSxnAvlv
	OIVc9M77L6Cs8lN/3oEj+ShI9IpyDhSF/yvYxep+/qq7kn1KHHSb8QtoR2gxPVDq/04HZ3bd6zyiX
	r64JklhMoMTphMLqQMYinYezIy9jHwx5LfvWtaWb4PMia4y25hh7c0EnS5yKpTwpL5pCeALMW/o0a
	gDnZaRWlSNB3oR4PHLRRACOim4HCtSP0ksPle+3YxwCWGEhzfvABOp6XIF4rAHOOsfyqNsJ65+Qz1
	6Bsy7KgHI/Q5wR3dM2VrS4AnTay8fLi9iKesiOwZQtfzrjpYjsOiGB23QRWe/L0AyHi3bwdbhUBpq
	UBNR+eeHxtoVHhvYGgVlqA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60332 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xYXST-000000035DT-1tDc;
	Wed, 02 Dec 2026 05:10:25 +0530
Date: Tue, 1 Dec 2026 15:40:24 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Pali =?iso-8859-1?Q?Roh=E1r?= <pali@kernel.org>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>, Marc Zyngier <maz@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: watchdog: maxim,max63xx: Add
 wdi-gpios
Message-ID: <a975d731-fc45-412a-acb2-202361a91ea9@roeck-us.net>
References: <20261124050118.87944-1-pepe.schlehofer@gmail.com>
 <20261124050118.87944-2-pepe.schlehofer@gmail.com>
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
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261124050118.87944-2-pepe.schlehofer@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.ozlabs.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xYXST-000000035DT-1tDc
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:60332
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 38
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDQkgEnO+HRlq2pzLKo1dg8kHo6z13KLDMVFGu4Ozib2R3wR/jFiYjKXxWKbXthSJkGRAyOxxkusBVtmgUm6/N7musry4BzXW/Cuu2PLI7I92s3OjM9w
 r8v5T5VfIl+BiyTUq4V6yRO+vEdvZoEtAeRzywumSAsrDCtjt259TH2SLFLqxxwPwmbhfA2pgX6UM2a0jM8YHrs8dv2U/DTFHuwAElq0wCYFIFdyQFvebM6U
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 06:01:16AM +0100, Josef Schlehofer wrote:
> From: Pali Rohár <pali@kernel.org>
> 
> On some boards only the SET pins of the watchdog are mapped to the
> register, and its WDI (watchdog input) pin is connected to a GPIO. The
> CZ.NIC Turris 1.x routers are wired this way.
> 
> Add an optional wdi-gpios property for that GPIO.
> 
> Signed-off-by: Pali Rohár <pali@kernel.org>
> [pepe.schlehofer@gmail.com: rename gpios to wdi-gpios, reword the description]
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Applied.

Thanks,
Guenter


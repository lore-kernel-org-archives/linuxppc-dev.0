Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45E2606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 05:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQZFpGZK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdqwn02Gcz3bnL;
	Tue, 01 Dec 2026 16:59:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796104792;
	cv=none; b=D0m0lpylI92FMcnizosvR3z+GefNcgi93MG7HcetCOpMm8Cr5K5uDlZQBO1QXFpr2Zz7Zggj9TSKqLh+TWUQBCR/lpzx6zoBh4oxvzu8nNHobEZPmyQkRKAdcQPz3eHXLhkRv1eBrNsoCX6SvrUgkx+kv/YVN+RLyk0kMCeWPr60iXQz0v76EI3hjllC3FrRfqitJDxQyVGiaIrWtiQnCfTbJc68Q6FY+cB2x0h/yIiV98OzSv+RAYn0H1K4OxFE5ndXcG+UXK2I0F4bUnES4DLXi8bH/gxUyTKhRdrTpbs9V7uCg3mwDl0UIjC1CRc88cmcpyPyARD4P1+yYusYqg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796104792; c=relaxed/relaxed;
	bh=REmvgGMg6D+Gj5tauBzE5U5NnQDr0h1EEff5mftOOQg=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=JeVOrkTlOEw8etREo+9mCEh+K81u3t+6UHakAbbPkN92bM9TScVevlUpZ+lp2l8vqhsF5Y1nxDGq51UFZwCP+a+IFyY/s2PVmB88PUgp+4PL92wGDK91jqPODhfGoM3caYFlRKZ2d2F7TurquiUq7RvjgtvYPjkxbaaBBjflNR6SPA0m7Q3hWHSx6hL4bN8z8KIMfqlYjkTEEg5eKM9a/Dwv4oNu3ZoIAlKA+TbqSvrJxig+Z+35CTfcSqw2YmABpb61E2ETSkoTBp3iKwg+lyhsxhljnz6fLOX1syW3snewxjT6bwSVpJIiOxYzJwz8CJ12WpizOGPVCAPezprLdQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQZFpGZK; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQZFpGZK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdqwm2mnvz3bmN
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 16:59:52 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4D482612AB;
	Tue,  1 Dec 2026 05:59:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A3AF1F00893;
	Tue,  1 Dec 2026 05:59:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796104789;
	bh=REmvgGMg6D+Gj5tauBzE5U5NnQDr0h1EEff5mftOOQg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mQZFpGZKooUrX8Cs0p5X2C5/OrHtJZAb8FNuXFRgTkjOKEBvwDeVmxtwYq5sO7sUA
	 N88mGat0xHxRhon/In+l+evDxO2oRnsC1eMhpAj1oWeqWwK4n+EIXL/uUv/QclgMZ3
	 Gl+csyISmZbRQsL96ozxAhWAavUR+hmuS7Ei49iLp8yEYDLz5RjO0E6VmHr8STiMGR
	 ryG/clFoM97uqpjyhIA+CwV0UPGyf9x4vWGmYjvS7yJFcnGsrsftt9TRAIKtG1VhYp
	 UFjzBkc3CxDEZbVlnmgqbF8sJAfK8XASQlTLjC6f7rV+M4BWhYHrW625eFhnX5658U
	 ZXnsTjTgPom7Q==
Date: Tue, 1 Dec 2026 06:59:45 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>, Marek =?utf-8?B?QmVow7pu?= <kabel@kernel.org>, 
	Tzung-Bi Shih <tzungbi@kernel.org>, Marc Zyngier <maz@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: watchdog: maxim,max63xx: Add
 wdi-gpios
Message-ID: <20261201-heavenly-vivacious-coucal-e9efb4@quoll>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261124050118.87944-2-pepe.schlehofer@gmail.com>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 06:01:16AM +0100, Josef Schlehofer wrote:
> From: Pali Roh=C3=A1r <pali@kernel.org>
>=20
> On some boards only the SET pins of the watchdog are mapped to the
> register, and its WDI (watchdog input) pin is connected to a GPIO. The
> CZ.NIC Turris 1.x routers are wired this way.
>=20
> Add an optional wdi-gpios property for that GPIO.
>=20
> Signed-off-by: Pali Roh=C3=A1r <pali@kernel.org>
> [pepe.schlehofer@gmail.com: rename gpios to wdi-gpios, reword the descrip=
tion]
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> ---

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof



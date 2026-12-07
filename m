Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A9E606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 17:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LOlCXPLz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjqXv1fXJz2y2T;
	Tue, 08 Dec 2026 04:56:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::429"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796666191;
	cv=none; b=MJnJb37CzFCjfO3br5kNgN0tcRMjnfHuCCOZPN0NY2CiT4yZIiM3Rg2e8t7VZ2dSOXThpXlqKZ8tf2N/RX7d4N6n+aHlT4nSt0pw6EvE7cn+i0oQYFO/s037jZkabg/b+BIocV6LRO7UMC5ZN9vuwIt6QgOX1AcR4WDgl9UdJpxzJAaH97yWQjDn8aZz8oS9ZpZCBJ02AiEXr8ekD+N8MI4bDTVdihODqT0unooKbYvHLarQ4BfG+esRDxKZwnoKUJvcJaAAWqQpRGqBvxCispy+cjHHexChayNrAFlK0wFzM/8CLHNqgB/9njpweYaJp2/zbl3837/Mk5Slj07QxA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796666191; c=relaxed/relaxed;
	bh=+xY7duXh1EnqmYg9CXHZEuCX7Gmp1JMwurIgA0Lpy7M=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=KgrM8UhThqe6dmChvsZ5gbBtNwJnk8uDDlnBOnQC3QDiwymBipokxk1O06JpEzqOjR2rW6rs8T7KzVM1mhFFPYW27o5EPzle31pofeOuTPAZocUwgfBe+7c6GJD0uKCJyZ7C/fgWW4DdrCTBGorcPz+Fejm45tP6ITi/IyGRVgeJd5EJ7Ew1HVXQL93Q4SwhQyvWFu73ejMcWkVgudSdFeNeYiK28ZkstIcKSvscSs2XJISDjyum56YzcagYpYrzzWwxgsauFopNOpJatwaNnUgCna8I9ro6kvKjLOQXOI3duUY/W0M/a5GE70Yed3CeWkqdgrwHGVpC9UdNTc64PA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=baylibre.com; dkim=pass (2048-bit key; secure) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LOlCXPLz; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com; envelope-from=ukleinek@baylibre.com; receiver=lists.ozlabs.org) smtp.mailfrom=baylibre.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LOlCXPLz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=baylibre.com (client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com; envelope-from=ukleinek@baylibre.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com [IPv6:2a00:1450:4864:20::429])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjqXs6tLgz2xLh
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 04:56:28 +1100 (AEDT)
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso3753377f8f.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 09:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796666185; x=1797270985; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+xY7duXh1EnqmYg9CXHZEuCX7Gmp1JMwurIgA0Lpy7M=;
        b=LOlCXPLzTATY5edVECqKIDgrKD2WmFvL1za0FDsrnSphKf34CypPgCNHayGGLW3vy4
         C6DqgQk0eyrU+5uzgZEAY9Xor4wux56sRR6LUnjlCGaLiVbH2j8lR3avwrtRPRWTnhdK
         +/YYVb9TZk+4Yd+ZUGP304hPHeg4UxYKcLVPRFoYacxlT0Yfaw6XrDwnPAj6SYYLnMGI
         7prAeqB7tQwKLGaCZcNX7bnK5N9u6aVLY1g5OgM6CW7hIc69FKwuWNTgyqr/y0t+ESwl
         0D7cpt4vnHdJZ3fvzKq1i3Pso29ougg/Cq9ONJePMOrRpgfeue49qgMjxsH1VqFa/IEM
         fjJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666185; x=1797270985;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+xY7duXh1EnqmYg9CXHZEuCX7Gmp1JMwurIgA0Lpy7M=;
        b=oLALWeGr3f3+r3TDlYEe6xfBjE78ZoEhLkhLnoKFCO1Yr/bl6GUkkfDyadmd5oO3jS
         nlZvqvBsQC2pe5kA1ZseJd3qwiDUXK1vTL0webzmBNqDSWwdLPJFqZMjV8Pf8kmcxS+I
         K81UIVCagCMfxJwrm+RfUOagQvW0dG7ODFm0jFP2ijM2gIJ4eWS69C6INreY4DdGHlw8
         BHXjjYyUpqETFKqxzrTG8259S1MjeXGdV6bvQIVzzUJehmT3BIcPX31p3f+rKhHgqATC
         qKnn1C1FdqHWc6pveWvL10L5WXN14GfI/MhKTTx2IClLkb8s80jk4GcuwwMTNv+DRH+W
         1gPQ==
X-Forwarded-Encrypted: i=1; AL+hErHARhWpYsPnTjQm59y+Dgw1rBaM4Wr/pXN37r5y9iSY4Ivn/83do9wF05t60Tw/FAEmm6a3BNSSAOl8uH8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFsbgOtFm4GD+NbsNuj0FHNwFVDWIB65qZP2ZCZUfk+7iV8YmDB
	tCgl6ZS0LMNnPtAGdv76iywOX2j5LKeu7QCDb5xdPepO2UGyEAA6I29QILYlf/d04aU=
X-Gm-Gg: AZFdTZeEp7QYd8oMIHAm/aGN9o3xNekhL7N3wE/jTPxf7BxaA4aNi8Zd9EKrd5FsolB
	M5X6FnBSOf3HCACseYU5Z7JEO2KS+TTFfBZ7r1ZkEEZMviaDWGntXYCfpl1FeIwOlANekbJRLIw
	Glwl52hc6DIpjgbjy0dqvP+4DB+rcAzpNLlkcS9hdRFcFJd/p09UIL4N6wuAFS4U2CQyt45Vlg/
	ci6WFr0VGND11KijwDQWvEQWVQRKBtz3EHVqsjXeDGzeIhzqvV+xP5e2OTX6FNiu5yENvARgQ0I
	er4f57r+b8zkKMccl5slxzE0a1b61YjTbXsEbFi6dI7Iee4dtfFcmgeQsWYAzACdL45ORLGqtjz
	NYEVVFHzPvEeV2KbD/I5tvuAaguAjl9CL3nWlSsBhhNARTgKhl4JOgjByVBC6LgwTpMEcelellu
	4TNYS8y/EN87biWQmN6ITRG7bdiBOkbFGY4Q6+UT8olWvTy1aFV/uBpn1YmeIsaAKoFO2Iq0ZiU
	l6H3v8CK6Ug/dhItfXfk2Zr3HhN4cFz+94imoZ9xawo/T3tN4sORcNI3r8tWfHJtgfZiIbHi0My
	tnLksf5zSIo4GjxWe0cfsPfS9IoctaQ8kb3vw86MrHmW/h8FE4ODwBz+cLU72rltLKBs3op8vg=
	=
X-Received: by 2002:a05:6000:1863:b0:4d7:a608:3795 with SMTP id ffacd0b85a97d-4d7a60838bcmr11897011f8f.23.1796666185224;
        Mon, 07 Dec 2026 09:56:25 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d16e29b89dsm28117443f8f.8.2026.12.07.09.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:56:24 -0800 (PST)
Date: Mon, 7 Dec 2026 18:56:22 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] powerpc: ibmebus: Don't include <linux/mod_devicetable.h>
Message-ID: <axbzOUI6ngKHKV1o@monoceros>
References: <20261207172501.1058112-2-u.kleine-koenig@baylibre.com>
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
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="gb755exkughva5c7"
Content-Disposition: inline
In-Reply-To: <20261207172501.1058112-2-u.kleine-koenig@baylibre.com>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--gb755exkughva5c7
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] powerpc: ibmebus: Don't include <linux/mod_devicetable.h>
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 06:25:01PM +0100, Uwe Kleine-K=F6nig wrote:
> <asm/ibmebus.h> has only a single consumer and among the various
> *_device_id only of_device_id is used:
>=20
> 	$ git grep -Eo "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|aux=
iliary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device=
_id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_m=
c_device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3=
c_device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_devic=
e_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_devi=
ce_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_e=
pf_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_=
device_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim=
_device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_ser=
vice_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|v=
chiq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device=
)_id|zorro_device_id|cpu_feature)\>" arch/powerpc/platforms/pseries/ibmebus=
=2Ec arch/powerpc/include/asm/ibmebus.h | sort -u
> 	arch/powerpc/platforms/pseries/ibmebus.c:of_device_id
>=20
> of_device_id is already provided by <linux/device.h>, so the include of
> <linux/mod_devicetable.h> can just be dropped.
>=20
> This changes brins us one step closer to the goal of removing
> <linux/mod_devicetable.h>.

Typo-alert. If you apply this patch, I'd appreciate a fixup for
s/changes/change/ and s/brins/brings/.

Best regards
Uwe

--gb755exkughva5c7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsW80QACgkQj4D7WH0S
/k6PvQf/fxG9LHuOCTgxZSdobFJ6NYgBbewTnXIamUvNrKAEcVNsj9ftyLxBPQ1Q
0Uf6zCopT1cSXE05iiQxSxY8+vXXcZHUYWaMF7l6wobmineyzlO9M7hCZJLh6dbr
+P3te+STFMO6DdRtoHas68Oh808OdmwWbV+Mr96n6GUHctjbTSE4pS/tF6srxJAh
/cD/JMBkDKGLbGXWQ4ux1mvl+xzNPYQiWnCI+AESEoyM5pPChHp+5YpgD/kcpAqF
D/p14LOaHUPSgaoWo8OpssB6Tz4bZmw30P1lbpisoG/Wen3O1pvu7So4gLgh45x5
QQ+fFhKhP5qxMXP/Awfd7/+b+1twHw==
=ZXl1
-----END PGP SIGNATURE-----

--gb755exkughva5c7--


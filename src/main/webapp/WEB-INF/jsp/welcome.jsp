<%@ page session="false" trimDirectiveWhitespaces="true" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="petclinic" tagdir="/WEB-INF/tags" %>

<spring:url value="/resources/images/pets.png" var="petsImage"/>
<spring:url value="/owners/find" var="ownersUrl"/>
<spring:url value="/vets" var="vetsUrl"/>

<petclinic:layout pageName="home">

<style>
.home-dashboard {
    font-family: Arial, sans-serif;
    color: #243247;
    padding-bottom: 40px;
}

.home-hero {
    background: linear-gradient(120deg, #123c55, #167d80);
    color: white;
    border-radius: 18px;
    padding: 45px 35px;
    margin: 20px 0 30px;
    overflow: hidden;
    box-shadow: 0 10px 28px rgba(20, 60, 80, 0.18);
}

.home-hero h1 {
    font-size: 36px;
    font-weight: 700;
    margin: 0 0 15px;
}

.home-hero p {
    font-size: 16px;
    line-height: 1.7;
    max-width: 540px;
    color: #e2f4f3;
}

.home-hero img {
    max-height: 210px;
    max-width: 100%;
    object-fit: contain;
    margin: 10px auto;
}

.home-button {
    display: inline-block;
    background: #ffffff;
    color: #12666d;
    padding: 12px 23px;
    border-radius: 8px;
    font-weight: bold;
    text-decoration: none;
    margin-top: 12px;
    transition: 0.2s;
}

.home-button:hover {
    background: #dff5ef;
    color: #123c55;
    text-decoration: none;
}

.home-section-title {
    font-size: 25px;
    font-weight: 700;
    margin: 30px 0 8px;
    color: #18364b;
}

.home-section-subtitle {
    color: #718096;
    margin-bottom: 22px;
}

.home-card {
    background: #ffffff;
    border: 1px solid #e6edf2;
    border-radius: 14px;
    padding: 25px 22px;
    margin-bottom: 22px;
    min-height: 205px;
    box-shadow: 0 5px 18px rgba(30, 55, 75, 0.06);
    transition: transform 0.2s, box-shadow 0.2s;
}

.home-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 25px rgba(30, 55, 75, 0.12);
}

.home-icon {
    width: 52px;
    height: 52px;
    border-radius: 13px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 27px;
    margin-bottom: 17px;
}

.icon-blue { background: #e5f0ff; }
.icon-green { background: #e1f7ed; }
.icon-orange { background: #fff0df; }
.icon-purple { background: #f0eaff; }

.home-card h3 {
    font-size: 19px;
    font-weight: 700;
    color: #243b53;
    margin: 0 0 10px;
}

.home-card p {
    font-size: 14px;
    color: #718096;
    line-height: 1.6;
    min-height: 44px;
}

.home-card a {
    color: #087e83;
    font-weight: bold;
    text-decoration: none;
}

.home-card a:hover {
    color: #104d65;
    text-decoration: underline;
}

.home-footer {
    background: #f0f8f8;
    border-radius: 13px;
    padding: 22px;
    margin-top: 12px;
    text-align: center;
    color: #42616d;
}

@media (max-width: 767px) {
    .home-hero {
        padding: 30px 22px;
    }
    .home-hero h1 {
        font-size: 28px;
    }
}
</style>

<div class="home-dashboard">

    <div class="home-hero">
        <div class="row">
            <div class="col-md-7">
                <p style="font-size:13px; letter-spacing:2px; font-weight:bold;">
                    WELCOME TO PETCLINIC
                </p>
                <h1>Care for Every Paw. ❤️</h1>
                <p>
                    Your friendly pet healthcare management center.
                    Manage pet owners, keep track of pets, and connect
                    with experienced veterinarians — all in one place.
                </p>
                <a class="home-button" href="${ownersUrl}">
                    Explore Pet Clinic &rarr;
                </a>
            </div>

            <div class="col-md-5 text-center">
                <img src="${petsImage}" alt="A cat and a dog"
                     class="img-responsive center-block"/>
            </div>
        </div>
    </div>

    <h2 class="home-section-title">Explore Our Services</h2>
    <p class="home-section-subtitle">
        Everything you need to manage your pet clinic.
    </p>

    <div class="row">

        <div class="col-md-6 col-lg-3">
            <div class="home-card">
                <div class="home-icon icon-blue">👨‍👩‍👧</div>
                <h3>Pet Owners</h3>
                <p>Find and manage pet owner information and their details.</p>
                <a href="${ownersUrl}">Manage Owners &rarr;</a>
            </div>
        </div>

        <div class="col-md-6 col-lg-3">
            <div class="home-card">
                <div class="home-icon icon-green">🐾</div>
                <h3>Pets</h3>
                <p>View pet profiles, details, and medical information.</p>
                <a href="${ownersUrl}">Explore Pets &rarr;</a>
            </div>
        </div>

        <div class="col-md-6 col-lg-3">
            <div class="home-card">
                <div class="home-icon icon-orange">🩺</div>
                <h3>Veterinarians</h3>
                <p>Meet the veterinary professionals caring for your pets.</p>
                <a href="${vetsUrl}">Meet Our Vets &rarr;</a>
            </div>
        </div>

        <div class="col-md-6 col-lg-3">
            <div class="home-card">
                <div class="home-icon icon-purple">📅</div>
                <h3>Visits</h3>
                <p>Access pet records to view and manage their visits.</p>
                <a href="${ownersUrl}">Manage Visits &rarr;</a>
            </div>
        </div>

    </div>

    <div class="home-footer">
        <h3>Because Every Pet Deserves the Best Care 🐶🐱</h3>
        <p style="margin-bottom:0;">
            Making pet healthcare management simple, organized, and friendly.
        </p>
    </div>

</div>

</petclinic:layout>
